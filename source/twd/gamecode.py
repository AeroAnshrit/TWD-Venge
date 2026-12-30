from pathlib import Path as P
import re,sys,subprocess,os
base=P(__file__).resolve().parents[2]
q=base/'source/qcsrc'
compiler=base/'source/gmqcc/qcc.exe'
if not compiler.exists():
 subprocess.check_call(['g++','-std=c++11','-D_GLIBCXX_NO_ASSERTIONS','-DNDEBUG','-O0','-w','-static',*[str(f) for f in compiler.parent.glob('*.cpp') if f.name not in ('exec.cpp','test.cpp')],'-o',str(compiler)])
mod=base/'data/zzz-twd-venge.pk3dir'
subprocess.check_call([str(compiler),'-std=gmqcc','-o',str(mod/'menu.dat'),str(base/'source/twd/room.qc')])
os.chdir(q)
for mode in ('server','client'):
 d='SVQC' if mode=='server' else 'CSQC'
 file='progs' if mode=='server' else 'csprogs'
 src=subprocess.check_output(('gcc -E -xc -I. -DGMQCC -DXONOTIC=1 -DWATERMARK="TWD-Venge" -DNDEBUG=1 -DENABLE_EFFECTINFO=0 -DENABLE_DEBUGDRAW=0 -DENABLE_DEBUGTRACE=0 -DGAMEQC -D'+d+' '+mode+'/progs.inc').split())
 P('../../'+mode+'.qc').write_bytes(re.sub(rb'^#(?:line)? (\d+) "(.*)".*',rb'\n#pragma file(\2)\n#pragma line(\1)',src,flags=re.M))
 subprocess.run([str(compiler),'-std=gmqcc','-Ooverlap-locals','-O3','-Wno-field-redeclared','-futf8','-fno-bail-on-werror','-frelaxed-switch','-freturn-assignments','-o','../../'+file+'.dat','../../'+mode+'.qc'],check=True)


 (base/(file+'.dat')).replace(mod/(file+'.dat'))

