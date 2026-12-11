/* Test the shipped WASM through the Wokwi ABI with a virtual GPIO/timer host.
 * This verifies fixture logic and binary imports, not STM32/Wokwi timing.
 */
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const crypto = require('node:crypto');
const root = path.resolve(__dirname, '..');
const binary = fs.readFileSync(path.join(root, 'tests/chips/lr5-auto-probe.chip.wasm'));
const module_ = new WebAssembly.Module(binary);
const memory = new WebAssembly.Memory({initial: 4});
const view = new DataView(memory.buffer);
let instance, watch, timer, now = 0, due = null;
const pins = [], writes = [], starts = [];
function stringAt(address) {
    const data = new Uint8Array(memory.buffer);
    let end = address;
    while (data[end]) ++end;
    return new TextDecoder().decode(data.subarray(address, end));
}
const env = {
    memory,
    pinInit(address, mode) {
        const id = pins.length;
        pins.push({name: stringAt(address), mode, value: mode === 17 ? 1 : 0});
        return id;
    },
    pinRead(pin) { return pins[pin].value; },
    pinWrite(pin, value) {
        pins[pin].value = value;
        writes.push({at_us: now, pin, value});
    },
    pinWatch(pin, config) {
        assert.equal(watch, undefined);
        watch = {pin, context: view.getUint32(config, true),
            edge: view.getUint32(config + 4, true),
            callback: view.getUint32(config + 8, true)};
        return 1;
    },
    timerInit(config) {
        assert.equal(timer, undefined);
        timer = {context: view.getUint32(config, true),
            callback: view.getUint32(config + 4, true)};
        return 1;
    },
    timerStart(id, delay, repeat) {
        assert.equal(id, 1);
        assert.equal(repeat, 0);
        starts.push({at_us: now, delay_us: delay});
        due = now + delay;
    },
    timerStop(id) { assert.equal(id, 1); due = null; }
};
instance = new WebAssembly.Instance(module_, {env});
assert.equal(instance.exports.__wokwi_api_version_1(), 1);
instance.exports.chipInit();
assert.deepEqual(pins.map(p => p.name), ['GO', 'OUT']);
assert.equal(pins[0].mode, 3);  // input with pull-down
assert.equal(pins[1].mode, 16); // output initially LOW
assert.equal(pins[1].value, 0);
assert.equal(watch.edge, 3);
assert.equal(due, null);
const table = instance.exports.__indirect_function_table;
function edge(value) {
    pins[0].value = value;
    table.get(watch.callback)(watch.context, watch.pin, value);
}
function advance(target) {
    assert.ok(target >= now);
    if (due !== null && due <= target) {
        now = due;
        due = null;
        table.get(timer.callback)(timer.context);
    }
    now = target;
}
edge(1);
advance(4999);
assert.equal(pins[1].value, 0);
edge(1); // duplicate watch notifications must not shift the deadline
assert.equal(due, 5000);
advance(5000);
assert.equal(pins[1].value, 1);
advance(9000);
assert.equal(writes.filter(w => w.value === 1).length, 1);
edge(0);
assert.equal(pins[1].value, 0);
edge(1); // early workload completion cancels the pulse
advance(10000);
edge(0);
advance(15000);
assert.equal(pins[1].value, 0);
assert.equal(writes.filter(w => w.value === 1).length, 1);
table.get(timer.callback)(timer.context); // stale callback after cancel
assert.equal(pins[1].value, 0);
edge(1); // next run must rearm
advance(20000);
assert.equal(pins[1].value, 1);
edge(0);
assert.equal(pins[1].value, 0);
assert.deepEqual(writes.filter(w => w.value === 1).map(w => w.at_us), [5000, 20000]);
assert.ok(starts.every(s => s.delay_us === 5000));
console.log(JSON.stringify({
    result: 'PASS_LOCAL_FIXTURE_ABI_ONLY',
    fixture_sha256: crypto.createHash('sha256').update(binary).digest('hex'),
    pulse_delay_us: 5000,
    active_edge: 'RISING',
    checks: ['WASM instantiation and callbacks', 'idle LOW', '5 ms delay',
        'duplicate-edge deadline', 'cancel before deadline', 'stale callback after cancel',
        'next-run rearm'],
    actual_wokwi_controller_run: 'NOT_RUN'
}, null, 2));
