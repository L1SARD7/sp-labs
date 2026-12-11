// Execute shipped WASM with an API clock; independently decode its TX waveform.
// This tests the model and serial protocol, not a running STM32/Wokwi instance.
const fs=require('fs'),path=require('path'),assert=require('assert/strict');
function fixture(){
  const memory=new WebAssembly.Memory({initial:4});
  const bytes=new Uint8Array(memory.buffer),view=new DataView(memory.buffer);
  const definition=JSON.parse(fs.readFileSync(path.join(__dirname,'../chips/lab3-source-v5.chip.json'),'utf8')).pins;
  const pins=new Map(),names=new Map(),values=new Map(),timers=new Map(),edges=[];
  let instance,now=0;
  const word=p=>view.getUint32(p,true);
  const string=p=>{let s='';while(bytes[p])s+=String.fromCharCode(bytes[p++]);return s;};
  function schedule(id,ns,repeat){const t=timers.get(id);assert(t);assert(ns>0);Object.assign(t,{at:now+ns,period:ns,repeat:!!repeat});}
  const env={
    memory,
    pinInit(p,mode){const name=string(p),id=definition.indexOf(name);assert(id>=0,name);pins.set(name,id);names.set(id,name);values.set(id,mode===2||mode===17?1:0);return id;},
    pinRead(id){return values.get(id)||0;},
    pinWrite(id,value){assert(names.has(id));if(values.get(id)!==value)edges.push({time_us:now/1000,name:names.get(id),value});values.set(id,value);},
    timerInit(p){const id=timers.size+1;timers.set(id,{ctx:word(p),fn:word(p+4),at:Infinity});return id;},
    timerStart(id,us,repeat){schedule(id,us*1000,repeat);},
    timerStartNanos(id,ns,repeat){schedule(id,Math.round(ns),repeat);},
  };
  const mod=new WebAssembly.Module(fs.readFileSync(path.join(__dirname,'../chips/lab3-source-v5.chip.wasm')));
  assert(!WebAssembly.Module.imports(mod).some(x=>['uartInit','uartWrite','pinWatch'].includes(x.name)));
  instance=new WebAssembly.Instance(mod,{env});instance.exports.chipInit();
  function until(us){
    const end=Math.round(us*1000);assert(end>=now);
    for(;;){
      let next=null;for(const t of timers.values())if(t.at<=end&&(!next||t.at<next.at))next=t;
      if(!next)break;
      now=next.at;next.at=next.repeat?now+next.period:Infinity;
      instance.exports.__indirect_function_table.get(next.fn)(next.ctx);
    }
    now=end;
  }
  return{pins,values,edges,get now(){return now/1000;},until,
    set(name,v){assert(pins.has(name));values.set(pins.get(name),v);},elapse(us){until(now/1000+us);}};
}

function decodeTx(edges){
  const signal=[{time_us:0,value:1},...edges.filter(x=>x.name==='TX')];
  const times=signal.map(x=>x.time_us),bit=1e6/115200,result=[];let after=-1;
  function at(t){let lo=0,hi=times.length;while(lo<hi){const mid=(lo+hi)>>1;if(times[mid]<=t)lo=mid+1;else hi=mid;}return lo?signal[lo-1].value:1;}
  for(const x of signal){
    if(x.value||x.time_us<after||at(x.time_us+bit/2))continue;
    let byte=0;for(let i=0;i<8;i++)byte|=at(x.time_us+(1.5+i)*bit)<<i;
    assert.equal(at(x.time_us+9.5*bit),1,'UART stop bit');
    result.push({time_us:x.time_us,byte});after=x.time_us+9.6*bit;
  }
  return result;
}
const eventEdges=f=>f.edges.filter(x=>x.name==='EVENT');
const hello='SOURCE_V5_READY\n',burst='status\n'.repeat(40);
const s=fixture();assert.equal(s.values.get(s.pins.get('EVENT')),1);
s.elapse(5000);assert.equal(eventEdges(s)[0].time_us,2000);
assert.equal(Buffer.from(decodeTx(s.edges).map(x=>x.byte)).toString(),hello);
s.set('GO',1);s.elapse(150000);assert.equal(eventEdges(s).length,1);
assert.equal(decodeTx(s.edges).length,hello.length,'EN=LOW suppresses UART');
s.set('GO',0);s.elapse(1000);s.set('EN',1);const starts=[],offsets=[];
for(let i=0;i<35;i++){
  starts.push(s.now);s.set('GO',1);s.elapse(110000);
  const events=eventEdges(s);assert.equal(events.length,1+2*(i+1));
  const [up,down]=events.slice(-2);assert.deepEqual([up.value,down.value],[1,0]);
  assert.equal(down.time_us-up.time_us,2000);const delay=up.time_us-starts[i];
  assert(delay>=5000&&delay<=105000);offsets.push(delay);
  s.elapse(300000);assert.equal(eventEdges(s).length,1+2*(i+1),'steady GO must not retrigger');
  s.set('GO',0);s.elapse(1000);
}
assert(new Set(offsets).size>30);
s.set('EN',0);s.set('GO',1);s.elapse(150000);assert.equal(eventEdges(s).length,71);
const serial=decodeTx(s.edges);assert.equal(Buffer.from(serial.map(x=>x.byte)).toString(),hello+burst.repeat(35));
for(let i=0;i<35;i++){const frame=serial[hello.length+i*280];assert(frame.time_us>=starts[i]&&frame.time_us-starts[i]<=100.01);}

const trace=JSON.parse(fs.readFileSync(path.join(__dirname,'../docs/metrics/rev2-wokwi/fixture-inputs.json'),'utf8'));
const replay=fixture();let enabled=0;const realStarts=[];
for(const x of trace){replay.until(x.time_us);replay.set(x.name,x.value);if(x.name==='EN')enabled=x.value;if(x.name==='GO'&&x.value&&enabled)realStarts.push(x.time_us);}
replay.elapse(110000);assert.equal(realStarts.length,35);
const replaySerial=decodeTx(replay.edges);assert.equal(Buffer.from(replaySerial.map(x=>x.byte)).toString(),hello+burst.repeat(35));
const pulses=eventEdges(replay).filter(x=>x.time_us>5000);assert.equal(pulses.length,70);
for(let i=0;i<35;i++){
  const [up,down]=pulses.slice(2*i,2*i+2);assert(up.time_us-realStarts[i]>=5000&&up.time_us-realStarts[i]<=105000);
  assert.equal(down.time_us-up.time_us,2000);
  const frame=replaySerial[hello.length+i*280];assert(frame.time_us-realStarts[i]>=0&&frame.time_us-realStarts[i]<=100.01);
}
console.log('WASM GPIO-UART tests: PASS (startup identity, UART 115200 8N1 decoded from TX edges, EN/GO, 35 pulses, 9800 payload bytes, no UART API imports)');
