import os,re,pathlib,subprocess,concurrent.futures
P=pathlib.Path
root=P(__file__).resolve().parent
os.chdir(root.parent/'darkplaces')
m=P('makefile.inc').read_text()
files=re.findall(r'(\w+)\.o\b',m.split('OBJ_COMMON=')[1].split('OBJ_MENU=')[0])+'builddate sys_win vid_wgl thread_null menu mvm_cmds snd_main snd_mem snd_mix snd_ogg snd_wav snd_win cd_shared cd_win'.split()
def compile(f):
 if P(f+'.o').exists() and P(f+'.o').stat().st_mtime>P(f+'.c').stat().st_mtime:return 0
 return subprocess.call(('gcc -std=gnu11 -O2 -fno-strict-aliasing -w -Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration -DNOSUPPORTIPV6 -DCONFIG_MENU -DCONFIG_CD -D_FILE_OFFSET_BITS=64 -I. -c '+f+'.c').split())
with concurrent.futures.ThreadPoolExecutor(4) as ex:
 if sum(ex.map(compile,files)):raise SystemExit(1)
P('room.rc').write_text('1 ICON "'+(root.parent.parent/'TWD-Venge.ico').as_posix()+'"\n')
with P('room.rc').open('a') as rc:
 rc.write('1 24 "'+(root/'TWD-Venge.manifest').as_posix()+'"\n')
subprocess.check_call(['windres' ,'room.rc','room.res.o'])
subprocess.check_call(['gcc','-o','../../TWD-Venge.exe','room.res.o']+[f+'.o' for f in files]+'-static -mwindows -lwinmm -luser32 -lgdi32 -ldxguid -ldinput -lcomctl32 -lws2_32 -liphlpapi'.split())


