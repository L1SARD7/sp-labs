#!/usr/bin/env python3
import sys,socket,pathlib,os
if '--version' in sys.argv:
 print('HOST_MOCK_GDB_NOT_SIMULATION');sys.exit(0)
a=sys.argv;port=int(a[a.index('--gdb-server-port')+1]);serial=pathlib.Path(a[a.index('--serial-log-file')+1]);vcd=pathlib.Path(a[a.index('--vcd-file')+1])
if os.environ.get('CAPTURE_QA_CASE')=='cli-error':
 print('HOST_MOCK startup failure',file=sys.stderr);sys.exit(9)
server=socket.socket();server.setsockopt(socket.SOL_SOCKET,socket.SO_REUSEADDR,1);server.bind(('127.0.0.1',port));server.listen();conn,_=server.accept();conn.settimeout(20)
last=None;bad_sent=False

def pkt(payload,bad=False):
 global last
 wire=b'$'+payload.encode()+b'#'+('%02x'%((sum(payload.encode())+(1 if bad else 0))&255)).encode()
 conn.sendall(wire)
 if not bad:last=wire
 else:last=b'$'+payload.encode()+b'#'+('%02x'%(sum(payload.encode())&255)).encode()
while True:
 c=conn.recv(1)
 if not c:break
 if c==b'+':continue
 if c==b'-':conn.sendall(last);continue
 if c==b'\x03':assert not serial.exists();pkt('T05thread:1;');continue
 if c!=b'$':raise AssertionError(repr(c))
 data=b''
 while True:
  c=conn.recv(1)
  if c==b'#':break
  data+=c
 checksum=conn.recv(2);assert int(checksum,16)==sum(data)&255
 conn.sendall(b'+');command=data.decode()
 if command=='?':pkt('S05')
 elif command=='qSupported':pkt('' if os.environ.get('CAPTURE_QA_CASE')=='empty-features' else 'PacketSize=400;qXfer:features:read+')
 elif command=='c':
  print('HOST_MOCK_NOT_MCU live console only',flush=True)
  print('SAVE t_us=20000000 duration_us=900000 status=OK generation=2',flush=True)
  print('[capture mock] Expected text matched: "generation=2"',flush=True)
  assert not serial.exists()

 elif command=='g':pkt('0*~0*B',bad=not bad_sent);bad_sent=True
 elif command.startswith('m'):
  address,length=[int(v,16) for v in command[1:].split(',')]
  if os.environ.get('CAPTURE_QA_CASE')=='memory-error' and address==0x20000000:pkt('E01')
  elif address==0xe000e200:pkt('E01')
  else:pkt(bytes((address+i)&255 for i in range(length)).hex())
 elif command=='D':
  pkt('OK')
  serial.write_text('HOST_MOCK_NOT_MCU delayed serial log\nSAVE status=OK generation=2SAVE status=OK generation=3\n')
  vcd.write_text('$comment HOST_MOCK_NOT_MCU $end\n')
  break
 else:raise AssertionError(command)
conn.close();server.close()
