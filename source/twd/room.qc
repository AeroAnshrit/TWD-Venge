void(string s) cmd = #13;
float(string s) cv = #14;
void(string s,string v) setcv = #15;
float(float v) floor = #35;
float(string s) len = #52;
string(string a,...) cat = #53;
string(string s,float i,float count) sub = #54;
float() state = #62;
vector() mouse = #66;
string(string s) get = #71;
string(float a) chr = #223;
float(vector p,string s,vector size,vector color,float alpha,float flags) text = #455;
float(vector p,string s,vector size,vector color,float alpha,float flags) pic = #456;
float(vector p,vector size,vector color,float alpha,float flags) fill = #457;
void(float mode) dest = #601;
void(float mode) target = #603;
float visible, row, hover, sx, sy, ox, oy;
vector white = '0.94 0.98 1';
vector blue = '0.05 0.76 1';
vector muted = '0.55 0.72 0.85';
vector xy(float x,float y) {return '1 0 0'*(x*sx)+'0 1 0'*(y*sy);}
vector pos(float x,float y) {return xy(x+ox,y+oy);}
void label(float x,float y,string s,float size,vector color) {
 text(pos(x,y),s,xy(size*0.83,size),color,1,0);
}
void m_toggle(float mode) {
 if(mode==2) visible=!visible; else visible=mode;
 if(visible){dest(2);target(2);}else{dest(0);target(1);}
}
float roomLogic, roomMode, arena, setupRoom, settings, direction;
float logicCount = 3;
string logicName(float i){
 if(i==0)return "1. Godot Arena";
 if(i==1)return "2. Xonotic Classic";
 return "3. Top-Down Core";
}
string logicCfg(float i){
 if(i==0)return "logic-godot-arena.cfg";
 if(i==1)return "logic-xonotic.cfg";
 return "logic-topdown.cfg";
}
string logicGuns(float i){
 if(i==0)return "Guns: HLAC, Mines, Seeker, Arc, Electro";
 if(i==1)return "Guns: Full Xonotic Arsenal (Pickups)";
 return "Guns: Shotgun, MG, Rifle, Mortar";
}
float logicModeCount(float l){
 if(l==0)return 12;
 if(l==2)return 7;
 return 19;
}
float logicModeID(float l,float idx){
 if(l==0){
  if(idx==0)return 0;
  if(idx==1)return 1;
  if(idx==2)return 2;
  if(idx==3)return 3;
  if(idx==4)return 4;
  if(idx==5)return 5;
  if(idx==6)return 8;
  if(idx==7)return 9;
  if(idx==8)return 10;
  if(idx==9)return 11;
  if(idx==10)return 12;
  return 13;
 }
 if(l==2){
  if(idx==0)return 0;
  if(idx==1)return 1;
  if(idx==2)return 2;
  if(idx==3)return 5;
  if(idx==4)return 7;
  if(idx==5)return 12;
  return 13;
 }
 return idx;
}
float currentMode(){
 return logicModeID(roomLogic, roomMode);
}
float modeCount = 19;
string modeName(float i){
 if(i==0)return "Deathmatch";
 if(i==1)return "Team Deathmatch";
 if(i==2)return "Capture the Flag";
 if(i==3)return "Clan Arena";
 if(i==4)return "Freeze Tag";
 if(i==5)return "Domination";
 if(i==6)return "Key Hunt";
 if(i==7)return "Last Man Standing";
 if(i==8)return "Keepaway";
 if(i==9)return "Team Keepaway";
 if(i==10)return "Mayhem";
 if(i==11)return "Team Mayhem";
 if(i==12)return "Survival";
 if(i==13)return "Duel";
 if(i==14)return "Onslaught";
 if(i==15)return "Assault";
 if(i==16)return "Nexball";
 if(i==17)return "Race";
 if(i==18)return "Race CTS";
 return "Deathmatch";
}
string modeCvar(float i){
 if(i==0)return "g_dm";
 if(i==1)return "g_tdm";
 if(i==2)return "g_ctf";
 if(i==3)return "g_ca";
 if(i==4)return "g_freezetag";
 if(i==5)return "g_domination";
 if(i==6)return "g_keyhunt";
 if(i==7)return "g_lms";
 if(i==8)return "g_keepaway";
 if(i==9)return "g_tka";
 if(i==10)return "g_mayhem";
 if(i==11)return "g_tmayhem";
 if(i==12)return "g_survival";
 if(i==13)return "g_duel";
 if(i==14)return "g_onslaught";
 if(i==15)return "g_assault";
 if(i==16)return "g_nexball";
 if(i==17)return "g_race";
 if(i==18)return "g_cts";
 return "g_dm";
}
string mapName(float i){
 if(i==0)return "Stormfront Keep";
 if(i==1)return "Biohazard Pit";
 if(i==2)return "Killhouse Foundry";
 if(i==3)return "Scorched Core";
 if(i==4)return "Chemical Breach";
 if(i==5)return "Flagline Bastion";
 if(i==6)return "Crossfire Court";
 if(i==7)return "Shatterpoint Flag";
 if(i==8)return "Blackout Sector";
 if(i==9)return "Ironclad Compound";
 if(i==10)return "Last Stand Arena";
 if(i==11)return "Blast Furnace";
 if(i==12)return "Orbital Flagway";
 if(i==13)return "Reactor Lockdown";
 if(i==14)return "Rushline CTF";
 if(i==15)return "Ground Zero";
 if(i==16)return "Velocity Trial";
 if(i==17)return "Cyberball Stadium";
 if(i==18)return "Redline District";
 if(i==19)return "Deadlock Duel";
 if(i==20)return "Deadlock Frontline";
 if(i==21)return "Silent Breach";
 if(i==22)return "Solar Citadel";
 if(i==23)return "Skyhook Capture";
 if(i==24)return "Bunker Assault";
 if(i==25)return "Trident Stronghold";
 if(i==26)return "Apex Flagzone";
 if(i==27)return "Total Warfare";
 if(i==28)return "Neon Sector";
 if(i==29)return "Winter Garden";
 return "Stormfront Keep";
}
string mapID(float i){
 if(i==0)return "stormkeep";
 if(i==1)return "afterslime";
 if(i==2)return "atelier";
 if(i==3)return "boil";
 if(i==4)return "bromine";
 if(i==5)return "catharsis";
 if(i==6)return "courtfun";
 if(i==7)return "dance";
 if(i==8)return "darkzone";
 if(i==9)return "erbium";
 if(i==10)return "finalrage";
 if(i==11)return "fuse";
 if(i==12)return "geoplanetary";
 if(i==13)return "glowplant";
 if(i==14)return "go";
 if(i==15)return "implosion";
 if(i==16)return "leave_em_behind";
 if(i==17)return "nexballarena";
 if(i==18)return "opium";
 if(i==19)return "runningman";
 if(i==20)return "runningmanctf";
 if(i==21)return "silentsiege";
 if(i==22)return "solarium";
 if(i==23)return "space-elevator";
 if(i==24)return "techassault";
 if(i==25)return "trident";
 if(i==26)return "vorix";
 if(i==27)return "warfare";
 if(i==28)return "xoylent";
 if(i==29)return "w_garden";
 return "stormkeep";
}
float mapCount(float i){
 if(i==0)return 19;
 if(i==1)return 19;
 if(i==2)return 9;
 if(i==3)return 20;
 if(i==4)return 20;
 if(i==5)return 12;
 if(i==6)return 19;
 if(i==7)return 19;
 if(i==8)return 19;
 if(i==9)return 18;
 if(i==10)return 19;
 if(i==11)return 19;
 if(i==12)return 18;
 if(i==13)return 12;
 if(i==14)return 2;
 if(i==15)return 1;
 if(i==16)return 2;
 if(i==17)return 3;
 if(i==18)return 2;
 return 18;
}
float list0(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 if(i==18)return 29;
 return 0;
}
float list1(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 20;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 if(i==18)return 29;
 return 0;
}
float list2(float i){
 if(i==0)return 5;
 if(i==1)return 6;
 if(i==2)return 7;
 if(i==3)return 12;
 if(i==4)return 14;
 if(i==5)return 15;
 if(i==6)return 20;
 if(i==7)return 23;
 if(i==8)return 26;
 return 5;
}
float list3(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 7;
 if(i==6)return 8;
 if(i==7)return 9;
 if(i==8)return 10;
 if(i==9)return 11;
 if(i==10)return 13;
 if(i==11)return 15;
 if(i==12)return 18;
 if(i==13)return 20;
 if(i==14)return 21;
 if(i==15)return 22;
 if(i==16)return 25;
 if(i==17)return 27;
 if(i==18)return 28;
 if(i==19)return 29;
 return 0;
}
float list4(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 7;
 if(i==6)return 8;
 if(i==7)return 9;
 if(i==8)return 10;
 if(i==9)return 11;
 if(i==10)return 13;
 if(i==11)return 15;
 if(i==12)return 18;
 if(i==13)return 20;
 if(i==14)return 21;
 if(i==15)return 22;
 if(i==16)return 25;
 if(i==17)return 27;
 if(i==18)return 28;
 if(i==19)return 29;
 return 0;
}
float list5(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 4;
 if(i==4)return 9;
 if(i==5)return 10;
 if(i==6)return 12;
 if(i==7)return 13;
 if(i==8)return 15;
 if(i==9)return 18;
 if(i==10)return 20;
 if(i==11)return 21;
 return 0;
}
float list6(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 7;
 if(i==6)return 8;
 if(i==7)return 9;
 if(i==8)return 10;
 if(i==9)return 11;
 if(i==10)return 13;
 if(i==11)return 15;
 if(i==12)return 18;
 if(i==13)return 20;
 if(i==14)return 21;
 if(i==15)return 22;
 if(i==16)return 25;
 if(i==17)return 27;
 if(i==18)return 29;
 return 0;
}
float list7(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 if(i==18)return 29;
 return 0;
}
float list8(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 if(i==18)return 29;
 return 0;
}
float list9(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 return 0;
}
float list10(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 20;
 if(i==14)return 21;
 if(i==15)return 22;
 if(i==16)return 25;
 if(i==17)return 27;
 if(i==18)return 28;
 return 0;
}
float list11(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 20;
 if(i==14)return 21;
 if(i==15)return 22;
 if(i==16)return 25;
 if(i==17)return 27;
 if(i==18)return 28;
 return 0;
}
float list12(float i){
 if(i==0)return 0;
 if(i==1)return 1;
 if(i==2)return 2;
 if(i==3)return 3;
 if(i==4)return 4;
 if(i==5)return 8;
 if(i==6)return 9;
 if(i==7)return 10;
 if(i==8)return 11;
 if(i==9)return 13;
 if(i==10)return 15;
 if(i==11)return 18;
 if(i==12)return 19;
 if(i==13)return 21;
 if(i==14)return 22;
 if(i==15)return 25;
 if(i==16)return 27;
 if(i==17)return 28;
 return 0;
}
float list13(float i){
 if(i==0)return 0;
 if(i==1)return 3;
 if(i==2)return 8;
 if(i==3)return 9;
 if(i==4)return 10;
 if(i==5)return 11;
 if(i==6)return 19;
 if(i==7)return 21;
 if(i==8)return 22;
 if(i==9)return 27;
 if(i==10)return 28;
 if(i==11)return 29;
 return 0;
}
float list14(float i){
 if(i==0)return 6;
 if(i==1)return 20;
 return 6;
}
float list15(float i){
 if(i==0)return 24;
 return 24;
}
float list16(float i){
 if(i==0)return 6;
 if(i==1)return 17;
 return 6;
}
float list17(float i){
 if(i==0)return 0;
 if(i==1)return 6;
 if(i==2)return 16;
 return 0;
}
float list18(float i){
 if(i==0)return 6;
 if(i==1)return 16;
 return 6;
}
float selectedMap(float i){
 if(i==0)return list0(arena);
 if(i==1)return list1(arena);
 if(i==2)return list2(arena);
 if(i==3)return list3(arena);
 if(i==4)return list4(arena);
 if(i==5)return list5(arena);
 if(i==6)return list6(arena);
 if(i==7)return list7(arena);
 if(i==8)return list8(arena);
 if(i==9)return list9(arena);
 if(i==10)return list10(arena);
 if(i==11)return list11(arena);
 if(i==12)return list12(arena);
 if(i==13)return list13(arena);
 if(i==14)return list14(arena);
 if(i==15)return list15(arena);
 if(i==16)return list16(arena);
 if(i==17)return list17(arena);
 if(i==18)return list18(arena);
 return list0(arena);
}
void cycleChoice(float step){
 if(row==0){
  roomLogic=roomLogic+step;
  if(roomLogic<0)roomLogic=logicCount-1;
  if(roomLogic>=logicCount)roomLogic=0;
  if(roomLogic==0)setcv("room_logic","0");
  else if(roomLogic==1)setcv("room_logic","1");
  else setcv("room_logic","2");
  roomMode=0;
  arena=0;
 }else if(row==1){
  float mc=logicModeCount(roomLogic);
  roomMode=roomMode+step;
  if(roomMode<0)roomMode=mc-1;
  if(roomMode>=mc)roomMode=0;
  arena=0;
 }else{
  float m=currentMode();
  arena=arena+step;
  if(arena<0)arena=mapCount(m)-1;
  if(arena>=mapCount(m))arena=0;
 }
}
float characterCount = 6;
string characterName(float i){
 if(i==1)return "Shino";
 if(i==2)return "Shibu";
 if(i==3)return "Neko";
 if(i==4)return "Fumiriya";
 if(i==5)return "Fumiriya Blue";
 return "Erebus (original)";
}
string characterID(float i){
 if(i==1)return "shino";
 if(i==2)return "shibu";
 if(i==3)return "neko";
 if(i==4)return "fumiriya";
 if(i==5)return "fumiriya_dark";
 return "erebus";
}
float currentCharacter(){
 string m=get("_cl_playermodel");
 float i;
 for(i=1;i<characterCount;i=i+1) if(m==cat("models/player/",characterID(i),".iqm"))return i;
 return 0;
}
void cycleCharacter(float step){
 float i=currentCharacter()+step;
 if(i<0)i=characterCount-1;
 if(i>=characterCount)i=0;
 cmd(cat("playermodel models/player/",characterID(i),".iqm\nplayerskin 0\n"));
}
void openSetup(){
 roomLogic=cv("room_logic");
 if(roomLogic<0||roomLogic>=logicCount)roomLogic=0;
 roomMode=0;
 arena=0;
 setupRoom=1;
 row=3;
 hover=-1;
}
void launchRoom(){
 float m=currentMode();
 setupRoom=0;
 row=1;
 m_toggle(0);
 cmd("exec host-room.cfg\n");
 cmd(cat("exec ",logicCfg(roomLogic),"\n"));
 cmd(cat(modeCvar(m)," 1\n"));
 cmd(cat("map ",mapID(selectedMap(m)),"\n"));
}
void m_init(){ row=1; hover=-1; }
void m_shutdown(){}
void m_keyup(float k,float a){}
void m_keydown(float k,float a){
 if(!visible)return;
 if(settings){
  if(k==27){settings=0;row=4;return;}
  if(k==128||k==129||k==9){row=1-row;return;}
  if(k==512){if(hover<0||hover>1)return;row=hover;}
  if(row==0){
   if(k==130)cycleCharacter(-1);
   if(k==131||k==13)cycleCharacter(1);
   if(k==512)cycleCharacter(direction);
  }else if(k==13||k==512){settings=0;row=4;}
  return;
 }
 if(setupRoom){
  if(k==27){setupRoom=0;row=1;return;}
  if(k==128){row=row-1;if(row<0)row=4;return;}
  if(k==129||k==9){row=row+1;if(row>4)row=0;return;}
  if(k==512){if(hover<0||hover>4)return;row=hover;}
  if(row<3){
   if(k==130)cycleChoice(-1);
   if(k==131||k==13)cycleChoice(1);
   if(k==512)cycleChoice(direction);
  }else if(k==13||k==512){
   if(row==3)launchRoom();
   else {setupRoom=0;row=1;}
  }
  return;
 }
 if(k==27){if(state()==2)m_toggle(0);else row=5;return;}
 if(k==128){row=row-1;if(row<0)row=5;return;}
 if(k==129||k==9){row=row+1;if(row>5)row=0;return;}
 if(k==512){if(hover<0)return;row=hover;if(row==0||row==2)return;}
 if(k==13||k==512){
  if(row==0){row=1;return;}
  if(row==2)row=3;
  if(row==5){cmd("quit\n");return;}
  if(row==4){settings=1;row=0;hover=-1;return;}
  if(state()==2){if(row==1)m_toggle(0);else if(row==3){cmd("disconnect\n");row=1;}return;}
  string nick=get("room_name");
  if(!len(nick))nick="Player";
  if(row==3&&!len(get("room_host"))){row=2;return;}
  setcv("_cl_name",nick);
  cmd(cat("name ",nick,"\n"));
  if(row==1){openSetup();return;}
  m_toggle(0);
  cmd(cat("connect ",get("room_host"),":26000\n"));
  return;
 }
 if(state()==2 || (row!=0 && row!=2))return;
 string field="room_name";
 if(row==2)field="room_host";
 string v=get(field);
 if(k==127||a==8){if(len(v)>0)setcv(field,sub(v,0,len(v)-1));return;}
 if((row==0&&len(v)>=24)||(row==2&&len(v)>=15))return;
 if((a>=48&&a<=57)||(row==2&&a==46)||(row==0&&((a>=65&&a<=90)||(a>=97&&a<=122)||a==95||a==45)))
 setcv(field,cat(v,chr(a)));
}
void button(float id,float y,string s){
 vector bg='0.045 0.11 0.19';
 vector fg=white;
 if(id==hover||id==row){bg='0.03 0.31 0.51';fg=white;}
 fill(pos(518,y),xy(372,40),bg,1,0);
 if(id==row)fill(pos(518,y),xy(4,40),blue,1,0);
 label(536,y+11,s,17,fg);
}
void m_draw(float w,float h){
 if(!visible)return;
 float scale=h/540;
 if(w/960<scale)scale=w/960;
 sx=cv("vid_conwidth")*scale/w;
 sy=cv("vid_conheight")*scale/h;
 ox=(w/scale-960)*0.5;oy=(h/scale-540)*0.5;
 fill('0 0 0',xy(w/scale,h/scale),'0 0 0',1,0);
 pic(pos(-162,74),"gfx/loading",xy(760,380),white,1,0);
 fill(pos(460,55),xy(1,430),'0.04 0.22 0.38',1,0);
 if(settings)label(518,60,"Settings",31,white);
 else if(setupRoom)label(518,60,"Host room",31,white);
 else label(518,60,"TWD-Venge",31,white);
 label(518,104,"LAN PLAY   /   64 PLAYERS",14,blue);
 vector m=mouse();
 float x=m_x/sx-ox;float y=m_y/sy-oy;
 hover=-1;
 if(x>=518&&x<=890&&y>=149&&y<437){
  float r=floor((y-149)/48);
  if(y-149-48*r<40)hover=r;
 }
 if(settings){
  direction=1;if(x<704)direction=-1;
  if(hover>1)hover=-1;
  float c=currentCharacter();
  button(0,149,cat("< ",characterName(c)));
  label(857,160,">",17,white);
  button(1,197,"Back");
  if(c==0)pic(pos(604,250),cat("gfx/characters/",characterID(c)),xy(150,190),white,1,0);
  else pic(pos(666,250),cat("gfx/characters/",characterID(c)),xy(76,192),white,1,0);
 }else if(setupRoom){
  direction=1;if(x<704)direction=-1;
  float m=currentMode();
  button(0,149,cat("< ",logicName(roomLogic)));
  button(1,197,cat("< ",modeName(m)));
  button(2,245,cat("< ",mapName(selectedMap(m))));
  label(857,160,">",17,white);
  label(857,208,">",17,white);
  label(857,256,">",17,white);
  button(3,293,"Start match");
  button(4,341,"Back");
  label(518,434,logicGuns(roomLogic),12,blue);
 }else if(state()==2){
  if(hover==0||hover==2)hover=-1;
  label(518,161,"MATCH IN PROGRESS",15,muted);
  button(1,197,"Resume");
  button(3,293,"Leave room");
 }else{
  string cursor="";
  if(row==0)cursor="_";
  button(0,149,cat("Name   ",get("room_name"),cursor));
  button(1,197,"Host room");
  cursor="";if(row==2)cursor="_";
  button(2,245,cat("Host   ",get("room_host"),cursor));
  button(3,293,"Join room");
 }
 if(!setupRoom&&!settings){button(4,341,"Settings");button(5,389,"Quit");}
 label(518,453,cat("Your IP  ",get("room_ip")),14,muted);
 label(518,480,"UDP 26000   /   SAME NETWORK ONLY",13,blue);
 fill(m,xy(6,6),white,1,0);
}
void GameCommand(string command){if(command=="host" && state()!=2){m_toggle(1);openSetup();}}
