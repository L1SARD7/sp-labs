// Executes the shipped WASM binaries with mocked Wokwi API callbacks.
const fs = require('fs');
const assert = require('assert/strict');
function load(name) {
  const memory = new WebAssembly.Memory({ initial: 4 });
  const bytes = new Uint8Array(memory.buffer);
  const view = new DataView(memory.buffer);
  const pins = new Map(), states = new Map(), watches = new Map();
  let instance, spi, timer, timerUs, buffer, uart, now = 0, packets = [];
  const word = p => view.getUint32(p, true);
  const cstring = p => { let s=''; while (bytes[p]) s+=String.fromCharCode(bytes[p++]); return s; };
  const env = {
    memory,
    pinInit(p, mode) { const id = pins.size; pins.set(cstring(p),id); states.set(id,mode===2||mode===17?1:0); return id; },
    pinRead(p) { return states.get(p)||0; },
    pinWrite(p,v) { states.set(p,v); },
    pinWatch(p,c) { watches.set(p,{ ctx: word(c), fn: word(c+8) }); return 1; },
    spiInit(c) { spi={ctx:word(c),fn:word(c+20)}; return 1; },
    spiStart(id,p,n) { assert.equal(n,1); buffer=p; },
    spiStop() { buffer=undefined; },
    getSimNanos() { return now; },
    timerInit(c) { timer={ctx:word(c),fn:word(c+4)}; return 1; },
    timerStart(id,us) { timerUs=us; },
    uartInit(c) { uart={baud:word(c+12)}; return 1; },
    uartWrite(id,p,n) { packets.push(Buffer.from(bytes.slice(p,p+n))); return 1; },
  };
  const module = new WebAssembly.Module(fs.readFileSync(`chips/${name}.chip.wasm`));
  instance = new WebAssembly.Instance(module,{env});
  const call = (cb,...args) => instance.exports.__indirect_function_table.get(cb.fn)(cb.ctx,...args);
  instance.exports.chipInit();
  function set(name,value) {
    const p=pins.get(name), changed=states.get(p)!==value;
    states.set(p,value); if(changed && watches.has(p)) call(watches.get(p),p,value);
  }
  return {
    pins, states, packets, get uart() { return uart; }, get timerUs() { return timerUs; },
    set, elapse(us) { now+=us*1000; }, fire() { call(timer); },
    transfer(out) {
      set('CS',0); const rx=[];
      for(const b of out) { assert.notEqual(buffer,undefined); const p=buffer; rx.push(bytes[p]); bytes[p]=b; call(spi,p,1); }
      set('CS',1); return rx;
    }
  };
}
const f=load('w25q64');
assert.deepEqual(f.transfer([0x9f,0,0,0]).slice(1),[0xef,0x40,0x17]);
f.transfer([6]); assert.equal(f.transfer([5,0])[1],2);
f.transfer([2,0x7f,0xd0,0,0x12,0x34]);
assert.equal(f.transfer([5,0])[1],1); f.elapse(1000);
assert.deepEqual(f.transfer([3,0x7f,0xd0,0,0,0]).slice(4),[0x12,0x34]);
f.transfer([6]); f.transfer([2,0x7f,0xd0,0,0xf0]); f.elapse(1000);
assert.equal(f.transfer([3,0x7f,0xd0,0,0])[4],0x10); // NOR only clears bits
f.transfer([6]); f.transfer([0x20,0x7f,0xdf,0xff]);
assert.equal(f.transfer([5,0])[1],1); f.elapse(119999);
assert.equal(f.transfer([5,0])[1],1); f.elapse(1);
assert.equal(f.transfer([5,0])[1],0);
assert.equal(f.transfer([3,0x7f,0xd0,0,0])[4],255);
console.log('WASM NOR API tests: PASS (commands, busy timing and erase/program)');
require('./test_fixture_gpio.cjs');
