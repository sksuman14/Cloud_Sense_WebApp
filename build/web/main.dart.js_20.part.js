((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,G,E,H,I,C={
Sd(d){switch(d.a){case 0:return"Temperature"
case 1:return"Humidity"
case 2:return"Atm Pressure"
case 3:return"Wind Speed"
case 4:return"Rainfall"
case 5:return"Solar / Light"
case 6:return"Heat Index"
case 7:return"Dew Point"
case 8:return"Delta T (Spray)"
case 9:return"Battery Voltage"}},
zm(d){switch(d.a){case 0:case 6:case 7:case 8:return"\xb0C"
case 1:return"%"
case 2:return"hPa"
case 3:return"m/s"
case 4:return"mm"
case 5:return"W/m\xb2"
case 9:return"V"}},
de4(d){switch(d.a){case 0:return"\ud83c\udf21\ufe0f"
case 1:return"\ud83d\udca7"
case 2:return"\u23f1\ufe0f"
case 3:return"\ud83d\udca8"
case 4:return"\ud83c\udf27\ufe0f"
case 5:return"\u2600\ufe0f"
case 6:return"\ud83d\udd25"
case 7:return"\u2744\ufe0f"
case 8:return"\ud83c\udfaf"
case 9:return"\ud83d\udd0b"}},
bBH(){var x=0,w=B.w(y.T),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9
var $async$bBH=B.x(function(c1,c2){if(c1===1){t.push(c2)
x=u}for(;;)switch(x){case 0:u=4
x=7
return B.e(B.dS(new B.H(D.bCe,new C.bBJ(),y.X),!1,y.q),$async$bBH)
case 7:s=c2
r=B.a([],y.t)
for(a8=J.ar(s),a9=y.P;a8.q();){q=a8.gD(a8)
if(q.b===200)try{b0=q
p=A.a0.al(0,B.bC(B.bB(b0.e)).al(0,b0.w))
o=J.h(p,"devices")
if(o!=null&&J.cp(o))J.mN(r,J.hr(o,a9))}catch(c0){}}n=B.J(y.N,y.m)
m=new B.aj(Date.now(),0,!1)
for(a8=r,a9=a8.length,b2=0;b2<a8.length;a8.length===a9||(0,B.T)(a8),++b2){l=a8[b2]
b0=J.h(l,"deviceid#topic")
b3=b0==null?null:J.o(b0)
k=b3==null?"":b3
b0=J.h(l,"DeviceId")
if(b0==null)b0=J.h(l,"Device_ID")
if(b0==null)b0=J.h(l,"ANNAM_ID")
if(b0==null){b0=k
b4=J.a2(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.ic(k,"#")[0]:k}j=J.o(b0)
i=B.cOU(l)
if(J.as(i)===0)continue
h=i.toUpperCase()
if(J.j(h,"TS018")||J.j(h,"ANNAM001"))continue
g=B.eK(i)
b0=J.h(l,"Topic")
if(b0==null)b0=J.h(l,"topic")
if(b0==null){b0=k
b4=J.a2(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.ic(k,"#")[1]:""}f=A.d.F(J.o(b0))
e=B.ql(f)
d=J.as(f)!==0&&!J.j(f,"Unknown")?f:A.f.ga8(B.ol(i).split("#"))
a0=null
b0=J.h(l,"TimeStamp_IST")
if(b0==null)b0=J.h(l,"TimeStamp")
if(b0==null)b0=J.h(l,"Time_Stamp")
b6=b0==null?J.h(l,"human_time"):b0
a1=b6==null?J.h(l,"timestamp"):b6
if(a1!=null){a0=B.jF(J.o(a1))
if(a0==null)try{a0=B.b9("yyyy-MM-dd HH:mm:ss",null).hj(J.o(a1),!1,!1)}catch(c0){}}if(a0!=null){b0=m
b4=a0
b5=b0.a
b7=b4.a
b8=A.v.bB(b0.b-b4.b+1000*(b5-b7),36e8)<=2}else b8=!1
a2=b8
a3=B.bgB(l)
b0=J.h(l,"State")
if(b0==null)b0=J.h(l,"state")
a4=J.o(b0==null?"":b0)
if(J.as(k)===0){B.f(i)
B.f(d)}b0=J.as(g)!==0?g:i
b4=e.a
b5=J.as(a3)!==0?a3:"India"
b7=J.as(a4)!==0?a4:"Punjab / Kerala"
a5=new C.kV(i,b0,b4,b5,b7,a2,l)
J.cA(n,i,a5)}a8=n
a9=B.y(a8).i("bq<2>")
o=B.N(new B.bq(a8,a9),a9.i("F.E"))
a6=o
J.JD(a6,new C.bBK())
v=a6
x=1
break
u=2
x=6
break
case 4:u=3
b9=t.pop()
a7=B.W(b9)
B.d1().$1("Error in fetchAllStations: "+B.f(a7))
a8=B.a([],y.B)
v=a8
x=1
break
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$bBH,w)},
bBL(d,e){return C.dnf(d,e)},
dnf(b0,b1){var x=0,w=B.w(y.E),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$bBL=B.x(function(b2,b3){if(b2===1){t.push(b3)
x=u}for(;;)switch(x){case 0:a8=B.b90(b1)
if(a8==null){v=B.a([],y.t)
x=1
break}l=new B.aj(Date.now(),0,!1)
switch(b0){case"7days":k=B.b3(B.aJ(l),B.aR(l),B.b4(l),0,0,0,0,0).ci(-864e8)
j=k.ci(-5184e8)
break
case"30days":j=l.ci(-2592e9)
k=l
break
case"1day":default:k=l
j=k
break}i=B.b9("dd-MM-yyyy",null)
h=i.b_(j)
g=i.b_(k)
f=a8.c
if(b0==="7days"&&a8.d!=null){e=a8.d
e.toString
f=e}else if(b0==="30days"&&a8.e!=null){e=a8.e
e.toString
f=e}if(f.length===0){v=B.a([],y.t)
x=1
break}e=B.aw("[^0-9]",!0,!1,!1)
d=B.c9(B.aM(b1,e,""),null)
if(d==null)d=1
if(A.d.u(b1,"AWS_"))a0=A.d.bd(b1,4)
else{e=B.aw("^[A-Za-z]{2}",!0,!1,!1)
a0=e.b.test(b1)?A.d.bd(b1,2):b1}e=B.aw("^\\d+$",!0,!1,!1)
if(e.b.test(a0))a0=A.v.k(B.bZ(a0,null,null))
if(A.d.u(b1.toUpperCase(),"AT"))a0="AWS_Testing_"+d
else if(A.d.u(b1,"KR")||A.d.u(b1,"PJ")||A.d.m(b1,"Punjab")||A.d.m(b1,"ANNAM-PB")||A.d.m(b1,"ANNAM-KL"))a0=A.v.k(d)
else if(A.d.u(b1.toUpperCase(),"SH")||A.d.u(b1.toUpperCase(),"SOBHA"))a0=A.v.k(d!==0?d:1)
a1=A.d.aN(A.v.k(d),3,"0")
a2=A.d.aN(A.v.k(d),2,"0")
e=B.b9("MMM",null).b_(k)
a3=B.b9("yyyy-MM-dd",null).b_(j)
a4=B.b9("yyyy-MM-dd",null).b_(k)
a5=B.aM(f,"{deviceId}",a0)
a5=B.aM(a5,"{deviceIdPadded}",a1)
a5=B.aM(a5,"{deviceIdPadded2}",a2)
e=B.aM(a5,"{monthAbbr}",e.toLowerCase())
e=B.aM(e,"{deviceName}",b1)
e=B.aM(e,"{strDeviceId}",b1)
a5=b1==="CP001"?"1":"3"
e=B.aM(e,"{cpDeviceId}",a5)
e=B.aM(e,"{startdate}",h)
e=B.aM(e,"{enddate}",g)
e=B.aM(e,"{startdate_yyyy_mm_dd}",a3)
e=B.aM(e,"{enddate_yyyy_mm_dd}",a4)
a5=A.v.k(B.aJ(k))
e=B.aM(e,"{year}",a5)
a5=A.v.k(B.aR(k))
s=B.aM(e,"{month}",a5)
u=4
r=J.h0(s,"?")?"&":"?"
q=B.f(s)+B.f(r)+"t="+Date.now()
x=7
return B.e(B.d4(B.bg(q,0,null),null).df(0,A.j7),$async$bBL)
case 7:p=b3
if(p.b===200){e=p
o=A.a0.al(0,B.bC(B.bB(e.e)).al(0,e.w))
if(y.j.b(o)){e=J.hr(o,y.P)
v=e
x=1
break}else{e=y.P
if(e.b(o)){a5=J.h(o,"items")
a6=a5==null?J.h(o,"sensor_data_items"):a5
n=a6==null?J.h(o,"weather_items"):a6
if(n!=null){e=J.hr(n,e)
v=e
x=1
break}}}}u=2
x=6
break
case 4:u=3
a9=t.pop()
m=B.W(a9)
B.d1().$1("Error fetching station history for "+b1+": "+B.f(m))
x=6
break
case 3:x=2
break
case 6:v=B.a([],y.t)
x=1
break
case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$bBL,w)},
dnh(d){var x,w,v,u,t,s,r,q=null
if(d==null)return q
x=A.d.F(J.o(d))
if(J.as(x)===0)return q
v=B.c9(x,q)
if(v!=null&&J.as(x)>=10){if(J.as(x)===10)return new B.aj(B.eg(v*1000,0,!1),0,!1)
return new B.aj(B.eg(v,0,!1),0,!1)}u=["yyyy-MM-dd HH:mm:ss","dd-MM-yyyy HH:mm:ss","dd/MM/yyyy HH:mm:ss","yyyy-MM-ddTHH:mm:ss","yyyy-MM-dd hh:mm a","yyyy/MM/dd,HH:mm:ss","yyyy-MM-dd","dd-MM-yyyy"]
for(t=0;t<8;++t){w=u[t]
try{s=B.b9(w,q).hj(x,!1,!1)
return s}catch(r){}}return B.jF(x)},
O7(d,e){var x,w,v,u,t,s,r=new C.bBE(),q=new C.bBF(d,r)
switch(e.a){case 0:return q.$1(B.a(["CurrentTemperature","current_temperature","Temperature","temperature","NowTemperature","now_temperature","temp","temp_c","AverageTemperature","DailyMaximumTemperature","MaximumTemperature","CorrectedTemp","CorrectedTemperature"],y.s))
case 1:return q.$1(B.a(["CurrentHumidity","current_humidity","Humidity","humidity","NowRelativeHumidity","now_relative_humidity","now_humidity","AverageHumidity","MaximumRelativeHumidity","CorrectedHumidity"],y.s))
case 2:return q.$1(B.a(["now_pressure","NowPressure","AtmPressure","CurrentPressure","pressure","Pressure","Average_Pressure","Maximum_Pressure"],y.s))
case 3:return q.$1(B.a(["NowWindSpeed","now_wind_speed","CurrentWindSpeed","WindSpeed","wind_speed","AverageWindSpeed","max_wind_gust"],y.s))
case 4:return q.$1(B.a(["Rainfall","rainfall","RainfallHourly","RainfallDaily","RainfallCumulative","RainLevel","RainfallHourlyComulative","RainfallDailyComulative"],y.s))
case 5:return q.$1(B.a(["now_light","Solar_Radiation","SolarRadiation","Radiation","LightIntensity","solar_radiation","PAR","lux"],y.s))
case 9:return q.$1(B.a(["BatteryVoltage","battery_voltage","voltage","Battery","PanelVoltage"],y.s))
case 7:q=J.a2(d)
x=q.h(d,"DewPoint")
w=r.$1(x==null?q.h(d,"dew_point"):x)
if(w!=null)return w
v=C.O7(d,D.oF)
u=C.O7(d,D.rG)
if(v!=null&&u!=null&&u>0){t=17.27*v/(237.7+v)+Math.log(u/100)
return 237.7*t/(17.27-t)}return null
case 6:q=J.a2(d)
x=q.h(d,"HeatIndex")
if(x==null)x=q.h(d,"Heat_Index_Feels_Like")
w=r.$1(x==null?q.h(d,"feels_like"):x)
if(w!=null)return w
v=C.O7(d,D.oF)
u=C.O7(d,D.rG)
if(v!=null&&u!=null){if(v<27)return v
s=v*9/5+32
return(-42.379+2.04901523*s+10.14333127*u-0.22475541*s*u-0.00683783*s*s-0.05481717*u*u+0.00122874*s*s*u+0.00085282*s*u*u-0.00000199*s*s*u*u-32)*5/9}return null
case 8:q=J.a2(d)
x=q.h(d,"DeltaT")
w=r.$1(x==null?q.h(d,"delta_t"):x)
if(w!=null)return w
v=C.O7(d,D.oF)
u=C.O7(d,D.rG)
if(v!=null&&u!=null)return v-(v*Math.atan(0.151977*Math.sqrt(u+8.313659))+Math.atan(v+u)-Math.atan(u-1.676331)+0.00391838*Math.pow(u,1.5)*Math.atan(0.023101*u)-4.686035)
return null}},
dne(d,e){var x,w,v,u,t,s,r,q,p,o,n=B.a([],y.o)
for(x=J.ar(d),w=e===D.PG,v=e===D.oF,u=e===D.rG;x.q();){t=x.gD(x)
s=J.a2(t)
r=s.h(t,"TimeStamp_IST")
if(r==null)r=s.h(t,"TimeStamp")
if(r==null)r=s.h(t,"Time_Stamp")
if(r==null)r=s.h(t,"human_time")
if(r==null)r=s.h(t,"HumanTime")
q=r==null?s.h(t,"timestamp"):r
p=C.dnh(q==null?s.h(t,"EpochTime"):q)
if(p==null)continue
o=C.O7(t,e)
t=!1
if(o!=null)if(!isNaN(o))t=!(o==1/0||o==-1/0)
if(t){if(u)t=o<0||o>100
else t=!1
if(t)continue
if(v)t=o<-40||o>75
else t=!1
if(t)continue
if(w)t=o<300||o>1200
else t=!1
if(t)continue
n.push(new C.m7(p,o))}}A.f.cX(n,new C.bBG())
return n},
dnc(d,e){var x,w,v,u,t,s,r,q,p,o,n,m
if(e.length===0||A.f.e_(e,new C.bBn()))return B.a([],y.A)
x=new C.bBp(d)
w=B.a([],y.K)
v=y.k
u=B.ba(v)
for(t=e.length,s=y.i,r=0;r<e.length;e.length===t||(0,B.T)(e),++r){q=B.J(v,s)
for(p=J.ar(e[r]);p.q();){o=p.gD(p)
n=x.$1(o.a)
q.n(0,n,o.b)
u.C(0,n)}w.push(q)}m=B.N(u,u.$ti.i("ck.E"))
A.f.fS(m)
v=B.O(m).i("H<1,rk>")
v=B.N(new B.H(m,new C.bBo(w),v),v.i("ax.E"))
return v},
dnd(a2,a3,a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0=B.O(a2),a1=a0.i("a8<1>")
a0=a0.i("d3<1,a9>")
x=a0.i("F.E")
w=B.N(new B.d3(new B.a8(a2,new C.bBq(),a1),new C.bBr(),a0),x)
v=B.N(new B.d3(new B.a8(a2,new C.bBs(),a1),new C.bBw(),a0),x)
if(w.length!==0)A.f.cR(w,A.qR)
if(w.length!==0)A.f.cR(w,A.lt)
u=w.length!==0?A.f.cR(w,new C.bBx())/w.length:d
if(v.length!==0)A.f.cR(v,A.qR)
if(v.length!==0)A.f.cR(v,A.lt)
t=v.length!==0?A.f.cR(v,new C.bBy())/v.length:d
s=B.N(new B.a8(a2,new C.bBz(),a1),a1.i("F.E"))
r=d
if(s.length!==0){a0=B.O(s).i("H<1,a9>")
q=B.N(new B.H(s,new C.bBA(),a0),a0.i("ax.E"))
p=A.f.cR(q,new C.bBB())/q.length
new B.H(q,new C.bBC(),B.O(q).i("H<1,a9>")).cR(0,A.lt)
o=s.length
if(o>=3){n=new B.H(s,new C.bBD(),a0).cR(0,new C.bBt())/o
m=new B.H(s,new C.bBu(),a0).cR(0,new C.bBv())/o
for(a0=s.length,l=0,k=0,j=0,i=0;i<a0;++i){h=s[i]
a1=h.b
a1.toString
g=a1-n
a1=h.c
a1.toString
f=a1-m
l+=g*f
k+=g*g
j+=f*f}e=Math.sqrt(k*j)
r=e>0?A.j.bk(l/e,-1,1):d}}else p=d
if(w.length!==0)A.f.ga8(w)
if(v.length!==0)A.f.ga8(v)
if(!(p==null||u==null||t==null)){A.j.P(Math.abs(p),1)
if(r!=null)if(r>0.8)A.j.P(r,2)
else if(r>0.4)A.j.P(r,2)
else if(r<-0.3)A.j.P(r,2)
else A.j.P(r,2)
C.zm(a5)
C.Sd(a5)}return new C.b54()},
dng(d,e,f){var x,w,v,u,t,s,r,q,p=B.b9("yyyy-MM-dd HH:mm:ss",null),o=y.s,n=B.a(["Timestamp"],o)
A.f.B(n,new B.H(d,new C.bBM(e),B.O(d).i("H<1,c>")))
n.push("Spread ("+C.zm(e)+")")
n=A.f.aT(n,",")+"\n"
for(x=f.length,w=y.N,v=0;v<f.length;f.length===x||(0,B.T)(f),++v,n=r){u=f[v]
t=p.b_(u.a)
s=B.oz(d.length,new C.bBN(u),!0,w)
r=u.gaNS()
q=r==null?null:A.j.P(r,2)
if(q==null)q=""
r=B.a([t],o)
A.f.B(r,s)
r.push(q)
r=n+(A.f.aT(r,",")+"\n")}return n.charCodeAt(0)==0?n:n},
kV:function kV(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j},
m7:function m7(d,e){this.a=d
this.b=e},
rk:function rk(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.e=g},
b54:function b54(){},
og:function og(d,e){this.a=d
this.b=e},
bBJ:function bBJ(){},
bBI:function bBI(d){this.a=d},
bBK:function bBK(){},
bBE:function bBE(){},
bBF:function bBF(d,e){this.a=d
this.b=e},
bBG:function bBG(){},
bBn:function bBn(){},
bBp:function bBp(d){this.a=d},
bBo:function bBo(d){this.a=d},
bBm:function bBm(d){this.a=d},
bBq:function bBq(){},
bBr:function bBr(){},
bBs:function bBs(){},
bBw:function bBw(){},
bBx:function bBx(){},
bBy:function bBy(){},
bBz:function bBz(){},
bBA:function bBA(){},
bBB:function bBB(){},
bBC:function bBC(){},
bBD:function bBD(){},
bBt:function bBt(){},
bBu:function bBu(){},
bBv:function bBv(){},
bBM:function bBM(d){this.a=d},
bBN:function bBN(d){this.a=d},
djy(d,e){return new C.GW(d,e,null)},
GW:function GW(d,e,f){this.c=d
this.d=e
this.a=f},
agX:function agX(d,e,f,g,h,i){var _=this
_.d=d
_.e=!0
_.f=null
_.r=e
_.w=f
_.x=1
_.z=_.y=!1
_.Q=null
_.as=g
_.at=h
_.ay=i
_.CW=_.ch=$
_.c=_.a=null},
cvV:function cvV(){},
cvz:function cvz(d){this.a=d},
cvA:function cvA(d){this.a=d},
cvB:function cvB(d){this.a=d},
cvF:function cvF(d){this.a=d},
cvG:function cvG(d){this.a=d},
cvH:function cvH(d){this.a=d},
cvI:function cvI(d){this.a=d},
cvJ:function cvJ(d){this.a=d},
cvK:function cvK(){},
cvL:function cvL(){},
cvM:function cvM(d){this.a=d},
cvC:function cvC(d){this.a=d},
cvD:function cvD(d,e,f){this.a=d
this.b=e
this.c=f},
cvE:function cvE(d,e){this.a=d
this.b=e},
cvu:function cvu(d){this.a=d},
cvv:function cvv(d){this.a=d},
cvw:function cvw(d){this.a=d},
cvx:function cvx(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cvy:function cvy(d,e){this.a=d
this.b=e},
cvW:function cvW(d){this.a=d},
cvR:function cvR(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cvQ:function cvQ(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cvN:function cvN(d){this.a=d},
cvO:function cvO(d,e){this.a=d
this.b=e},
cvP:function cvP(d,e,f){this.a=d
this.b=e
this.c=f},
cvU:function cvU(d,e){this.a=d
this.b=e},
cuX:function cuX(){},
cuY:function cuY(d){this.a=d},
cuZ:function cuZ(){},
cv_:function cv_(d){this.a=d},
cv0:function cv0(){},
cv1:function cv1(d){this.a=d},
cv2:function cv2(){},
cv3:function cv3(d){this.a=d},
cv4:function cv4(){},
cv5:function cv5(){},
cv6:function cv6(d,e){this.a=d
this.b=e},
cvt:function cvt(){},
cvh:function cvh(d){this.a=d},
cvi:function cvi(d){this.a=d},
cvj:function cvj(d){this.a=d},
cvp:function cvp(d){this.a=d},
cvq:function cvq(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},
cvo:function cvo(d,e){this.a=d
this.b=e},
cvn:function cvn(d,e){this.a=d
this.b=e},
cve:function cve(d){this.a=d},
cvf:function cvf(d,e,f){this.a=d
this.b=e
this.c=f},
cvd:function cvd(d,e){this.a=d
this.b=e},
cvc:function cvc(d,e){this.a=d
this.b=e},
cvg:function cvg(d){this.a=d},
cva:function cva(d){this.a=d},
cv9:function cv9(d){this.a=d},
cvb:function cvb(d){this.a=d},
cv8:function cv8(d){this.a=d},
cvT:function cvT(d,e,f){this.a=d
this.b=e
this.c=f},
cvS:function cvS(d,e){this.a=d
this.b=e},
cv7:function cv7(){},
cvr:function cvr(){},
cvs:function cvs(){},
cvk:function cvk(){},
cvl:function cvl(){},
cvm:function cvm(){},
Q5:function Q5(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.a=j},
aUl:function aUl(){var _=this
_.d=""
_.e="All"
_.c=_.a=null},
cDm:function cDm(d,e){this.a=d
this.b=e},
cDn:function cDn(){},
cDh:function cDh(d,e){this.a=d
this.b=e},
cDi:function cDi(d){this.a=d},
cDj:function cDj(d){this.a=d},
cDg:function cDg(d,e){this.a=d
this.b=e},
cDk:function cDk(d,e,f){this.a=d
this.b=e
this.c=f},
cDf:function cDf(d,e){this.a=d
this.b=e},
cDd:function cDd(d,e){this.a=d
this.b=e},
cDl:function cDl(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cDe:function cDe(d,e){this.a=d
this.b=e}},D,K,L,F,M,N
J=c[1]
B=c[0]
A=c[2]
G=c[15]
E=c[48]
H=c[36]
I=c[43]
C=a.updateHolder(c[5],C)
D=c[50]
K=c[14]
L=c[34]
F=c[44]
M=c[40]
N=c[51]
C.kV.prototype={}
C.m7.prototype={}
C.rk.prototype={
gaNS(){var x=y.U,w=B.N(new B.e2(this.e,x),x.i("F.E"))
if(w.length<2)return null
return A.f.cR(w,A.lt)-A.f.cR(w,A.qR)}}
C.b54.prototype={}
C.og.prototype={
J(){return"ComparisonParam."+this.b}}
C.GW.prototype={
aa(){var x=y.B
return new C.agX(B.a([],x),B.a([],x),D.oF,B.a([],y.G),B.a([],y.A),B.mw(0,null,null))}}
C.agX.prototype={
gaxi(){var x=this.r
return x.length>1?x[1]:null},
p(){this.ay.p()
this.aE()},
aB(){var x=this
x.aK()
x.ch=B.Io(A.ds,x.gb__(),!0,A.c9,A.lk,1.5,null,A.hS,A.iI)
x.CW=B.Yu(!0,!1,!0,!0,!1,A.hU)
x.EL()},
b_0(a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=null,a0=a2.e
if(a0==null||a0.a.length===0)return A.bi
x=a0.a
w=A.f.gT(x).a
if(w instanceof B.aj)v=w
else v=typeof w=="number"?new B.aj(B.eg(A.j.bi(w),0,!1),0,!1):d
if(v!=null)u=e.x===1?B.b9("HH:mm",d).b_(v):B.b9("dd MMM HH:mm",d).b_(v)
else{t=w==null?d:J.o(w)
u=t==null?"":t}s=B.a([],y.n)
t=y.p
r=B.a([],t)
for(q=a0.c,p=0;p<x.length;++p){o=x[p].b
n=p<q.length?q[p]:p
m=e.r
l=n<m.length?m[n].d:"Device "+(n+1)
k=D.pv[A.v.aL(n,8)]
m=o!=null
if(m)s.push(o)
j=B.B(d,d,A.t,d,d,new B.D(k,d,d,d,d,d,A.aX),d,8,d,d,d,d,d,8)
i=B.d(l+": ",d,d,d,d,d,D.c1K,d,d,d)
r.push(new B.ad(A.oU,B.E(B.a([j,A.ad,i,B.d(m?A.j.P(o,2)+" "+C.zm(e.w):"--",d,d,d,d,d,E.nZ,d,d,d)],t),A.r,A.k,A.J,0,d,d),d))}if(e.r.length===2&&s.length===2){h=s[0]-s[1]
x=h>0?"+":""
g=x+A.j.P(h,2)+" "+C.zm(e.w)
f="Diff (\u0394): "}else{g=d
f=g}x=B.n(8)
q=B.a([B.d(u,d,d,d,d,d,E.aez,A.b5,d,d),D.axQ],t)
A.f.B(q,r)
if(f!=null&&g!=null)A.f.B(q,B.a([D.axO,B.E(B.a([B.d(f,d,d,d,d,d,D.c2i,d,d,d),B.d(g,d,d,d,d,d,D.c3g,d,d,d)],t),A.r,A.k,A.J,0,d,d)],t))
return B.f_(!1,A.au,!0,d,new B.dr(D.alE,B.cPH(B.B(d,B.L(q,A.br,d,A.k,A.J,0,A.y),A.t,d,d,new B.D(A.aU,d,d,x,D.bFH,d,A.z),d,d,d,d,A.dm,d,d,d),d),d),A.t,A.K,0,d,d,d,d,d,A.cE)},
v1(){var x=0,w=B.w(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m
var $async$v1=B.x(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:q=t.r
p=B.O(q).i("H<1,c>")
o=B.N(new B.H(q,new C.cvV(),p),p.i("ax.E"))
n=o
$.d2m=n
v=3
x=6
return B.e(B.dW(),$async$v1)
case 6:s=e
x=7
return B.e(s.cH("StringList","comparison_selected_sensors",n),$async$v1)
case 7:v=1
x=5
break
case 3:v=2
m=u.pop()
x=5
break
case 2:x=1
break
case 5:return B.u(null,w)
case 1:return B.t(u.at(-1),w)}})
return B.v($async$v1,w)},
EL(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6
var $async$EL=B.x(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:s.t(new C.cvz(s))
u=4
f={}
x=7
return B.e(C.bBH(),$async$EL)
case 7:r=a8
if(s.c==null){x=1
break}if(J.eN(r)){s.t(new C.cvA(s))
x=1
break}e=y.B
f.a=B.a([],e)
d=s.a
a0=d.c==null
x=!a0||d.d!=null?8:10
break
case 8:q=!a0?J.tI(r,new C.cvB(s),new C.cvF(r)):J.f3(r)
if(s.a.d!=null)a1=J.tI(r,new C.cvG(s),new C.cvH(r))
else a1=J.as(r)>1?J.h(r,1):J.f3(r)
p=a1
f.a=B.a([q,p],e)
x=9
break
case 10:o=B.dO($.d2m,!0,y.N)
x=J.as(o)===0?11:12
break
case 11:u=14
x=17
return B.e(B.dW(),$async$EL)
case 17:n=a8
a2=n.Qk("comparison_selected_sensors")
o=a2==null?B.a([],y.s):a2
u=4
x=16
break
case 14:u=13
a5=t.pop()
x=16
break
case 13:x=4
break
case 16:case 12:for(d=o,a0=d.length,a4=0;a4<d.length;d.length===a0||(0,B.T)(d),++a4){m=d[a4]
l=J.eS(r,new C.cvI(m))
if(J.cp(l)&&!A.f.cw(f.a,new C.cvJ(m)))f.a.push(J.f3(l))}case 9:if(f.a.length<2){k=J.eS(r,new C.cvK())
j=J.eS(r,new C.cvL())
i=J.cp(k)?J.f3(k):J.f3(r)
if(J.cp(j))p=J.f3(j)
else p=J.as(r)>1?J.h(r,1):J.f3(r)
h=p
if(i.c===h.c&&J.as(r)>1)h=J.tI(r,new C.cvM(i),new C.cvC(r))
f.a=B.a([i,h],e)}s.t(new C.cvD(f,s,r))
s.v1()
s.qL()
u=2
x=6
break
case 4:u=3
a6=t.pop()
g=B.W(a6)
if(s.c!=null)s.t(new C.cvE(s,g))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$EL,w)},
qL(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g
var $async$qL=B.x(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:if(s.r.length<2){x=1
break}s.t(new C.cvu(s))
u=4
k=s.x
if(k===7)j="7days"
else j=k===30?"30days":"1day"
r=j
k=s.r
x=7
return B.e(B.dS(new B.H(k,new C.cvv(r),B.O(k).i("H<1,an<Q<P<c,@>>>>")),!1,y.E),$async$qL)
case 7:q=e
p=J.c2(q,new C.cvw(s),y.Y).aZ(0)
k=s.x
if(k===1)i=30
else i=k===7?60:120
o=i
n=C.dnc(B.cY(0,0,0,0,o,0),p)
k=s.r
m=C.dnd(n,k[0].d,k[1].d,s.w)
if(s.c!=null)s.t(new C.cvx(s,p,n,m))
u=2
x=6
break
case 4:u=3
g=t.pop()
l=B.W(g)
if(s.c!=null)s.t(new C.cvy(s,l))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$qL,w)},
bqr(){var x=this
if(x.r.length<2)return
x.t(new C.cvW(x))
x.v1()
x.qL()},
atG(d){var x,w,v,u=this,t=u.c
t.toString
t=B.Z(t)
x=d==null
w=x?D.pv[A.v.aL(u.r.length,8)]:D.pv[A.v.aL(d,8)]
v=u.c
v.toString
B.cN_(A.K,new C.cvR(u,x,d,t.ax.a===A.a6,w),v,!0,null,!1,y.I)},
bmr(d){var x=this
if(x.r.length<=2)return
x.t(new C.cvU(x,d))
x.v1()
x.qL()},
a46(d){var x,w,v,u,t,s,r=this,q={}
if(J.eN(r.d))return
q.a=q.b=null
x=null
w=null
switch(d){case"punjab_kerala":x=q.b=J.tI(r.d,new C.cuX(),new C.cuY(r))
w=q.a=J.tI(r.d,new C.cuZ(),new C.cv_(r))
break
case"campus_farm":x=q.b=J.tI(r.d,new C.cv0(),new C.cv1(r))
w=q.a=J.tI(r.d,new C.cv2(),new C.cv3(r))
break
case"same_cluster":v=J.eS(r.d,new C.cv4()).aZ(0)
if(v.length>=2){u=v[0]
q.b=u
t=v[1]
q.a=t
w=t
x=u}else{s=J.eS(r.d,new C.cv5()).aZ(0)
if(s.length>=2){u=s[0]
q.b=u
t=s[1]
q.a=t
w=t
x=u}}break}if(x!=null&&w!=null){r.t(new C.cv6(q,r))
r.v1()
r.qL()}},
V_(){var x=0,w=B.w(y.H),v,u=this,t,s,r,q,p,o
var $async$V_=B.x(function(d,e){if(d===1)return B.t(e,w)
for(;;)switch(x){case 0:o=u.r
if(o.length<2||u.at.length===0){o=u.c
o.toString
B.cc(o,!0,"No aligned telemetry points available to export.","Export Notice")
x=1
break}t=B.O(o).i("H<1,c>")
s=B.N(new B.H(o,new C.cvt(),t),t.i("ax.E"))
o=u.at
r=C.dng(s,u.w,o)
o=C.Sd(u.w)
t=B.aw("\\s+",!0,!1,!1)
q=B.aM(o,t,"_")
o=u.r.length
t=""+u.x
p=u.c
p.toString
x=3
return B.e(B.Ts(p,r,"CloudSense_Compare_"+o+"_Devices_"+q+"_"+t+"d.csv","text/csv","CloudSense Multi-Station Weather Comparison ("+t+" Days)"),$async$V_)
case 3:case 1:return B.u(v,w)}})
return B.v($async$V_,w)},
I(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=B.dd(d,!0,y.C).a,m=B.aC(d,o,y.w).w.a.a<900,l=n?A.eG:D.arC,k=n?A.eu:A.i,j=n?A.i:A.ce,i=n?A.X:A.bg,h=n?A.bb:A.bE
if(p.e)x=B.by(B.L(B.a([D.NR,A.as,B.d("Loading nationwide weather stations...",o,o,o,o,o,B.l(o,o,n?A.X:A.Z,o,o,o,o,o,o,o,o,15,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,o,A.k,A.J,0,A.y),o,o)
else{x=p.f
if(x!=null){w=B.d("Unable to load stations",o,o,o,o,o,B.l(o,o,n?A.i:A.Z,o,o,o,o,o,o,o,o,18,o,o,A.B,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
x=B.a([D.aQ6,A.as,w,A.ak,B.d(x,o,o,o,o,o,B.l(o,o,n?A.ca:A.ac,o,o,o,o,o,o,o,o,13,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),A.b5,o,o),A.bG],y.p)
x.push(B.dB(A.xA,E.af5,p.gbfT(),B.c8(o,o,A.fk,o,o,o,o,o,o,A.u,o,o,o,o,o,o,o,o,o,o)))
x=B.by(new B.ad(A.e5,B.L(x,A.r,o,A.k,A.J,0,A.y),o),o,o)}else{x=p.aZi(n)
w=m?12:32
v=p.aZD(n,m,k,h,j,i)
u=m?12:32
t=p.aYV(n,k)
s=m?12:32
r=p.aY7(n,m,k,h)
q=m?12:32
q=B.btm(B.co(B.L(B.a([x,new B.ad(new B.ac(w,12,w,12),v,o),new B.ad(new B.ac(u,6,u,6),t,o),new B.ad(new B.ac(s,8,s,8),r,o),new B.ad(new B.ac(q,12,q,12),p.aY_(n,m,k,h,j),o),A.AE,A.RP],y.p),A.br,o,A.k,A.m,0,A.y),o,A.O,o,A.il,o,A.ag),A.fk,p.gbh_())
x=q}}return B.iC(D.ajn,l,x,o,A.wM,!1,o,o)},
aZi(d){var x=this,w=null,v=d?D.atH:A.bE
return B.B(w,B.co(B.E(B.a([B.d("QUICK CONTRASTS:",w,w,w,w,w,B.l(w,w,d?A.c9:A.OA,w,w,w,w,w,w,w,w,11,w,w,A.bd,w,w,!0,w,1,w,w,w,w,w,w),w,w,w),A.bX,x.a8K(d,"\ud83c\udf3e Punjab Plains vs Coastal Kerala",new C.cvh(x)),A.a1,x.a8K(d,"\ud83c\udfeb Campus Hub vs Agricultural Field",new C.cvi(x)),A.a1,x.a8K(d,"\ud83d\udd2c Same Cluster Micro-Deviance",new C.cvj(x))],y.p),A.r,A.k,A.m,0,w,w),w,A.O,w,w,w,A.Y),A.t,v,w,w,w,w,w,w,A.jX,w,w,w)},
a8K(d,e,f){var x=null,w=B.d(e,x,x,x,x,x,x,x,x,x),v=d?D.arQ:A.i,u=B.l(x,x,d?A.fV:A.bz,x,x,x,x,x,x,x,x,12,x,x,A.a8,x,x,!0,x,x,x,x,x,x,x,x),t=d?A.bb:A.eH
return B.cVv(v,0,w,u,f,x,new B.aO(B.n(16),A.G),new B.aI(t,1,A.A,-1))},
aZD(d,e,f,g,h,i){var x=this,w=null,v=B.d("Comparing "+x.r.length+" Devices",w,w,w,w,w,B.l(w,w,h,w,w,w,w,w,w,w,w,13,w,w,A.B,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),u=y.p,t=B.a([],u)
if(x.r.length>=2)t.push(B.mC(D.aLl,D.ca8,x.gbqq(),w))
t.push(A.a1)
t.push(B.dB(D.aPZ,D.c9i,new C.cvp(x),B.c8(w,w,A.fk,w,w,w,w,w,w,A.i,w,w,A.dm,w,new B.aO(B.n(8),A.G),w,w,w,w,w)))
return B.L(B.a([B.E(B.a([v,B.E(t,A.r,A.k,A.J,0,w,w)],u),A.r,A.aF,A.m,0,w,w),A.aW,B.dN(new C.cvq(x,e,d,f,g,h,i))],u),A.D,w,A.k,A.m,0,A.y)},
aYV(d,e){var x,w,v=this,u=null,t=d?A.X:A.Z
t=B.bA(t,D.MV,u,D.aQc,u,u,new C.cve(v),A.az,u,u,"Slide Left",A.e0)
x=v.c
x.toString
x=B.t7(x).MA(B.ef([A.cq,A.dy,A.dX],y.z))
w=y.M
w=B.N(new B.H(D.bG4,new C.cvf(v,d,e),w),w.i("ax.E"))
x=B.a7(B.HK(x,B.co(B.E(w,A.r,A.k,A.m,0,u,u),v.ay,A.O,u,A.mG,u,A.Y)),1,u)
w=d?A.X:A.Z
return B.E(B.a([t,x,B.bA(w,D.MV,u,D.aOD,u,u,new C.cvg(v),A.az,u,u,"Slide Right",A.e0)],y.p),A.r,A.k,A.m,0,u,u)},
aY7(d,e,f,g){var x,w,v,u=this,t=null,s=B.n(12),r=B.ag(g,A.A,1),q=y.p,p=B.E(B.a([B.d("TIME RANGE:",t,t,t,t,t,B.l(t,t,d?A.c9:A.fl,t,t,t,t,t,t,t,t,11,t,t,A.bd,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),A.aH,u.a8R(1,d,"24 Hours"),A.ad,u.a8R(7,d,"7 Days"),A.ad,u.a8R(30,d,"30 Days")],q),A.r,A.k,A.J,0,t,t),o=B.d("MODE:",t,t,t,t,t,B.l(t,t,d?A.c9:A.fl,t,t,t,t,t,t,t,t,11,t,t,A.bd,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),n=B.n(8),m=!u.y?B.r(51,A.fk.j()>>>16&255,A.fk.j()>>>8&255,A.fk.j()&255):A.K,l=B.n(8),k=!u.y
if(k)x=A.fk
else x=d?A.bb:A.eH
x=B.ag(x,A.A,1)
if(k)w=A.fk
else w=d?A.X:A.Z
w=B.ai(A.kX,w,t,t,16)
if(k)k=A.fk
else k=d?A.X:A.Z
l=B.f_(!1,A.au,!0,t,B.bW(!1,n,!0,B.hZ(B.E(B.a([w,A.av,B.d("Timeline",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.b9,new B.D(m,t,x,l,t,t,A.z),D.ED,t,t,t,t,A.f0,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cva(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cE)
x=B.n(8)
n=u.y?B.r(51,A.cY.j()>>>16&255,A.cY.j()>>>8&255,A.cY.j()&255):A.K
m=B.n(8)
k=u.y
if(k)w=A.cY
else w=d?A.bb:A.eH
w=B.ag(w,A.A,1)
if(k)v=A.cY
else v=d?A.X:A.Z
v=B.ai(A.T7,v,t,t,16)
if(k)k=A.cY
else k=d?A.X:A.Z
m=B.E(B.a([o,A.aH,l,A.ad,B.f_(!1,A.au,!0,t,B.bW(!1,x,!0,B.hZ(B.E(B.a([v,A.av,B.d("Scatter Correlation",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.b9,new B.D(n,t,w,m,t,t,A.z),D.ED,t,t,t,t,A.f0,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cvb(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cE)],q),A.r,A.k,A.J,0,t,t)
o=d?D.arM:A.bz
return B.B(t,B.cE(A.hT,B.a([p,m,B.dB(F.Ua,F.af7,u.gbgZ(),B.c8(t,t,o,t,t,t,t,t,t,A.i,t,t,A.dJ,t,new B.aO(B.n(8),A.G),t,t,t,A.dB,t))],q),A.cy,A.Y,A.a5,10,16),A.t,t,t,new B.D(f,t,r,s,t,t,A.z),t,t,t,t,A.jX,t,t,t)},
a8R(d,e,f){var x,w,v,u,t=null,s=this.x===d,r=B.n(8)
if(s)x=A.bz
else x=e?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rr
w=B.n(8)
v=s?A.B:A.aM
if(s)u=A.i
else u=e?A.X:A.jO
return B.bW(!1,r,!0,B.B(t,B.d(f,t,t,t,t,t,B.l(t,t,u,t,t,t,t,t,t,t,t,12,t,t,v,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),A.t,t,t,new B.D(x,t,t,w,t,t,A.z),t,t,t,t,A.rS,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cvT(this,s,d),t,t,t,t,t,t,t)},
aY_(d,e,f,g,h){var x,w,v,u,t,s,r=this,q=null,p=e?380:460,o=B.n(16),n=B.ag(g,A.A,1),m=B.a([new B.aZ(0,A.a4,B.r(10,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255),A.hl,10)],y.V)
if(r.y){x=r.r
x=x.length!==0?x[0]:q
x=x==null?q:x.d
if(x==null)x="Device 1"
w=r.gaxi()
w=w==null?q:w.d
if(w==null)w="Device 2"
w="Correlation Scatter: "+x+" (X) vs "+w+" (Y)"
x=w}else{x=r.w
x="Synchronized Time-Series: "+C.Sd(x)+" ("+C.zm(x)+")"}w=y.p
x=B.a([B.d(x,q,q,q,q,q,B.l(q,q,h,q,q,q,q,q,q,q,q,e?13:15,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q)],w)
if(!r.y){v=r.r.length
u=J.k_(v,y.l)
for(t=0;t<v;++t){s=r.r[t]
u[t]=B.E(B.a([B.B(q,q,A.t,q,q,new B.D(D.pv[A.v.aL(t,8)],q,q,q,q,q,A.aX),q,10,q,q,q,q,q,10),A.iP,B.d(s.d,q,q,q,q,q,L.AY,q,q,q)],w),A.r,A.k,A.J,0,q,q)}x.push(B.cE(A.a5,u,A.bx,A.Y,A.a5,6,8))}x=B.cE(A.hT,x,A.cy,A.Y,A.a5,8,12)
if(r.z)s=D.aqa
else{s=r.Q
if(s!=null)s=B.by(B.d(s,q,q,q,q,q,A.aea,q,q,q),q,q)
else if(A.f.e_(r.as,new C.cv7()))s=D.aqd
else s=r.y?r.aZq(d,h):r.aZS(d,h)}return B.B(q,B.L(B.a([x,A.ae,B.a7(s,1,q)],w),A.D,q,A.k,A.m,0,A.y),A.t,q,q,new B.D(f,q,n,o,m,q,A.z),q,p,q,q,A.ci,q,q,q)},
aZS(d,e){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.x
if(l===1)x=B.b9("HH:mm",m)
else x=l===7?B.b9("MM/dd HH:mm",m):B.b9("MM/dd",m)
l=n.ch
l===$&&B.b()
w=n.CW
w===$&&B.b()
v=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
u=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
v=B.BR(A.dh,x,A.p0,!0,m,A.eJ,!0,A.e1,0,u,new B.lP(m,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),A.iL,m,m,A.hP,A.iM,A.k8,new B.mV("Timestamp (IST)",v))
u=n.w
t=C.Sd(u)
u=C.zm(u)
s=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
r=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
u=B.qz(A.dh,m,r,new B.lP(m,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),m,m,A.hP,m,!1,new B.mV(t+" ("+u+")",s))
t=B.a([],y.D)
for(s=y.e,r=y.k,q=0;p=n.r,q<p.length;++q){o=n.as
o=q<o.length?o[q]:D.bEt
p=p[q]
t.push(G.aBC(D.pv[A.v.aL(q,8)],o,D.bLt,p.d,2.5,new C.cvr(),m,new C.cvs(),s,r))}return B.uU(A.i8,m,A.k7,A.co,A.K,0.7,v,u,t,m,l,w)},
aZq(d,e){var x,w,v,u,t,s=this,r=null,q=s.at,p=B.O(q).i("a8<1>"),o=B.N(new B.a8(q,new C.cvk(),p),p.i("F.E"))
q=B.aCO(A.ds,r,3000,!0,r,r)
p=s.CW
p===$&&B.b()
x=s.r
x=x.length!==0?x[0]:r
x=x==null?r:x.d
if(x==null)x="Station A"
w=C.zm(s.w)
v=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
u=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
x=B.qz(A.dh,r,u,new B.lP(r,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hP,r,!1,new B.mV(x+" ["+w+"]",v))
w=s.gaxi()
w=w==null?r:w.d
if(w==null)w="Station B"
v=C.zm(s.w)
u=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
t=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
return B.uU(A.i8,r,A.k7,A.co,A.K,0.7,x,B.qz(A.dh,r,t,new B.lP(r,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hP,r,!1,new B.mV(w+" ["+v+"]",u)),B.a([K.d_N(A.DR,o,D.bLs,"Synchronized Observation",r,new C.cvl(),new C.cvm(),y.F,y.r)],y.D),q,r,p)}}
C.Q5.prototype={
aa(){return new C.aUl()},
bGh(d,e){return this.w.$1(e)}}
C.aUl.prototype={
I(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m={},l=o.a,k=l.e,j=k?A.eu:A.i,i=k?A.i:A.ce,h=k?A.ca:A.bg
m.a=m.b=m.c=0
for(l=J.ar(l.c);l.q();){x=l.gD(l).c
if(B.n1(x))++m.a
else if(B.pi(x))++m.c
else ++m.b}w=B.a(["All","ANNAM","Partnership","Testing"],y.s)
v=J.eS(o.a.c,new C.cDh(o,new C.cDn())).aZ(0)
l=B.aC(d,n,y.w).w
x=k?A.dw:A.eH
x=B.by(B.B(n,n,A.t,n,n,new B.D(x,n,n,B.n(2),n,n,A.z),n,4,n,n,n,n,n,48),n,n)
u=y.p
t=B.E(B.a([B.d(o.a.f,n,n,n,n,n,B.l(n,n,i,n,n,n,n,n,n,n,n,18,n,n,A.B,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),B.bA(i,n,n,A.xB,n,n,new C.cDi(d),n,n,n,n,n)],u),A.r,A.aF,A.m,0,n,n)
s=B.l(n,n,i,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
r=B.l(n,n,h,n,n,n,n,n,n,n,n,13,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
q=B.ai(A.dx,o.a.r,n,n,n)
p=k?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rr
s=B.d_(n,A.aq,!1,n,!0,A.U,n,B.d2(),n,n,n,n,n,n,2,B.d8(n,new B.bJ(4,B.n(12),A.G),n,A.lT,n,n,n,n,!0,n,n,n,n,n,n,p,!0,n,n,n,n,n,n,n,n,n,n,n,n,n,r,"Search by station name, ID, or district...",n,n,n,n,n,n,n,n,n,!0,!0,!1,n,q,n,n,n,n,n,n,n,n,n,n,n,n),A.O,!0,n,!0,n,!1,n,A.aK,n,n,n,n,n,n,n,n,1,n,n,!1,"\u2022",n,new C.cDj(o),n,n,n,!1,n,n,!1,n,!0,n,A.at,n,n,n,n,n,n,n,n,n,n,n,s,!0,A.aj,n,A.aR,n,n,n,n)
q=y.b
r=B.N(new B.H(w,new C.cDk(o,k,new C.cDm(m,o)),q),q.i("ax.E"))
r=B.co(B.E(r,A.r,A.k,A.m,0,n,n),n,A.O,n,A.mG,n,A.Y)
q=v.length
return B.B(n,B.L(B.a([x,A.as,t,A.ae,s,A.ae,r,E.Qy,B.a7(q===0?B.by(B.d("No matching stations found.",n,n,n,n,n,B.l(n,n,h,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),n,n):B.oy(new C.cDl(o,v,i,h),q,n,n,A.ag,!1),1,n)],u),A.D,n,A.k,A.m,0,A.y),A.t,n,n,new B.D(j,n,n,A.v8,n,n,A.z),n,l.a.b*0.85,n,n,A.azS,n,n,n)}}
var z=a.updateTypes(["V(kV)","kV()","a9(rk)","V(rk)","an<~>()","V(Q<m7>)","c(kV)","a9(rk,A)","A(kV,kV)","A(m7,m7)","rk(aj)","m(a0,wx)","~()","an<Q<P<c,@>>>(kV)","Q<m7>(Q<P<c,@>>)","Q5(a0)","~(kV)","ad(og)","aj(m7,A)","a9(m7,A)","V(kV,c)"])
C.bBJ.prototype={
$1(d){return B.d4(B.bg(d,0,null),null).ei(new C.bBI(d))},
$S:88}
C.bBI.prototype={
$1(d){B.d1().$1("Error fetching station activity "+this.a+": "+B.f(d))
return B.w8('{"devices":[]}',500)},
$S:60}
C.bBK.prototype={
$2(d,e){var x=d.x
if(x!==e.x)return x?-1:1
return A.d.be(d.d,e.d)},
$S:z+8}
C.bBE.prototype={
$1(d){if(d==null)return null
if(typeof d=="number")return d
return B.b8(J.o(d))},
$S:350}
C.bBF.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o
for(x=d.length,w=this.a,v=J.a2(w),u=this.b,t=0;s=d.length,t<s;d.length===x||(0,B.T)(d),++t){r=d[t]
if(v.ar(w,r)&&v.h(w,r)!=null){q=u.$1(v.h(w,r))
if(q!=null)return q}}for(t=0;t<d.length;d.length===s||(0,B.T)(d),++t){p=d[t].toLowerCase()
for(x=v.geO(w),x=x.gao(x);x.q();){o=x.gD(x)
if(o.a.toLowerCase()===p&&o.b!=null){q=u.$1(o.b)
if(q!=null)return q}}}return null},
$S:1540}
C.bBG.prototype={
$2(d,e){return d.a.be(0,e.a)},
$S:z+9}
C.bBn.prototype={
$1(d){return J.eN(d)},
$S:z+5}
C.bBp.prototype={
$1(d){var x=A.v.bB(this.a.a,1000)
return new B.aj(B.eg(A.j.S(d.a/x)*x,0,!1),0,!1)},
$S:1541}
C.bBo.prototype={
$1(d){var x=this.a,w=B.O(x).i("H<1,a9?>"),v=B.N(new B.H(x,new C.bBm(d),w),w.i("ax.E"))
x=v.length
w=x!==0?v[0]:null
x=x>1?v[1]:null
return new C.rk(d,w,x,v)},
$S:z+10}
C.bBm.prototype={
$1(d){return J.h(d,this.a)},
$S:1542}
C.bBq.prototype={
$1(d){return d.b!=null},
$S:z+3}
C.bBr.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBs.prototype={
$1(d){return d.c!=null},
$S:z+3}
C.bBw.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBx.prototype={
$2(d,e){return d+e},
$S:15}
C.bBy.prototype={
$2(d,e){return d+e},
$S:15}
C.bBz.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.bBA.prototype={
$1(d){var x,w=d.b
w.toString
x=d.c
x.toString
return w-x},
$S:z+2}
C.bBB.prototype={
$2(d,e){return d+e},
$S:15}
C.bBC.prototype={
$1(d){return Math.abs(d)},
$S:1}
C.bBD.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBt.prototype={
$2(d,e){return d+e},
$S:15}
C.bBu.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBv.prototype={
$2(d,e){return d+e},
$S:15}
C.bBM.prototype={
$1(d){var x=this.a
return d+"_"+C.Sd(x)+" ("+C.zm(x)+")"},
$S:7}
C.bBN.prototype={
$1(d){var x=this.a.e,w=d<x.length?x[d]:null
x=w==null?null:A.j.P(w,2)
return x==null?"":x},
$S:121}
C.cvV.prototype={
$1(d){return d.c},
$S:z+6}
C.cvz.prototype={
$0(){var x=this.a
x.e=!0
x.f=null},
$S:0}
C.cvA.prototype={
$0(){var x=this.a
x.e=!1
x.f="No telemetry stations currently reporting. Please check network."},
$S:0}
C.cvB.prototype={
$1(d){var x=this.a.a.c
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cvF.prototype={
$0(){return J.f3(this.a)},
$S:z+1}
C.cvG.prototype={
$1(d){var x=this.a.a.d
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cvH.prototype={
$0(){var x=this.a,w=J.a2(x)
return w.gE(x)>1?w.h(x,1):w.gT(x)},
$S:z+1}
C.cvI.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cvJ.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cvK.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"punjab")||A.d.u(d.c,"PJ")||A.d.m(d.r.toLowerCase(),"punjab")},
$S:z+0}
C.cvL.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"kerala")||A.d.u(d.c,"KR")||A.d.m(d.r.toLowerCase(),"kerala")},
$S:z+0}
C.cvM.prototype={
$1(d){return d.c!==this.a.c},
$S:z+0}
C.cvC.prototype={
$0(){return J.h(this.a,1)},
$S:z+1}
C.cvD.prototype={
$0(){var x=this.b
x.d=this.c
x.r=this.a.a
x.e=!1},
$S:0}
C.cvE.prototype={
$0(){var x=this.a
x.e=!1
x.f="Error loading stations: "+B.f(this.b)},
$S:0}
C.cvu.prototype={
$0(){var x=this.a
x.z=!0
x.Q=null},
$S:0}
C.cvv.prototype={
$1(d){return C.bBL(this.a,d.c)},
$S:z+13}
C.cvw.prototype={
$1(d){return C.dne(d,this.a.w)},
$S:z+14}
C.cvx.prototype={
$0(){var x=this.a
x.as=this.b
x.at=this.c
x.z=!1},
$S:0}
C.cvy.prototype={
$0(){var x=this.a
x.z=!1
x.Q="Failed to load telemetry series: "+B.f(this.b)},
$S:0}
C.cvW.prototype={
$0(){var x=this.a.r,w=x[0]
x[0]=x[1]
x[1]=w},
$S:0}
C.cvR.prototype={
$1(d){var x=this,w=x.a,v=w.d,u=x.b,t=u?null:w.r[x.c],s=u?"Add Device to Compare (#"+(w.r.length+1)+")":"Select Device #"+(x.c+1)
return new C.Q5(v,t,x.d,s,x.e,new C.cvQ(w,d,u,x.c),null)},
$S:z+15}
C.cvQ.prototype={
$1(d){var x,w=this
B.aD(w.b,!1).aP(null)
if(w.c){x=w.a
if(A.f.cw(x.r,new C.cvN(d))){x=x.c
x.toString
B.cc(x,!0,d.d+" is already in the comparison list.","Already Selected")
return}x.t(new C.cvO(x,d))}else{x=w.a
x.t(new C.cvP(x,w.d,d))}x.v1()
x.qL()},
$S:z+16}
C.cvN.prototype={
$1(d){return d.c===this.a.c},
$S:z+0}
C.cvO.prototype={
$0(){this.a.r.push(this.b)},
$S:0}
C.cvP.prototype={
$0(){this.a.r[this.b]=this.c},
$S:0}
C.cvU.prototype={
$0(){A.f.eJ(this.a.r,this.b)},
$S:0}
C.cuX.prototype={
$1(d){return A.d.u(d.c,"PJ")||A.d.m(d.w.toLowerCase(),"punjab")},
$S:z+0}
C.cuY.prototype={
$0(){return J.f3(this.a.d)},
$S:z+1}
C.cuZ.prototype={
$1(d){return A.d.u(d.c,"KR")||A.d.m(d.w.toLowerCase(),"kerala")},
$S:z+0}
C.cv_.prototype={
$0(){return J.lC(this.a.d)},
$S:z+1}
C.cv0.prototype={
$1(d){return A.d.u(d.c,"CP")||A.d.m(d.f.toLowerCase(),"campus")||A.d.m(d.d,"CP")},
$S:z+0}
C.cv1.prototype={
$0(){return J.f3(this.a.d)},
$S:z+1}
C.cv2.prototype={
$1(d){var x=d.c
return A.d.u(x,"PJ")||A.d.m(d.f.toLowerCase(),"agri")||A.d.u(x,"WJ")},
$S:z+0}
C.cv3.prototype={
$0(){return J.lC(this.a.d)},
$S:z+1}
C.cv4.prototype={
$1(d){return A.d.u(d.c,"PJ")},
$S:z+0}
C.cv5.prototype={
$1(d){return A.d.u(d.c,"KR")},
$S:z+0}
C.cv6.prototype={
$0(){var x=this.a,w=x.b
w.toString
x=x.a
x.toString
this.b.r=B.a([w,x],y.B)},
$S:0}
C.cvt.prototype={
$1(d){return d.d},
$S:z+6}
C.cvh.prototype={
$0(){return this.a.a46("punjab_kerala")},
$S:0}
C.cvi.prototype={
$0(){return this.a.a46("campus_farm")},
$S:0}
C.cvj.prototype={
$0(){return this.a.a46("same_cluster")},
$S:0}
C.cvp.prototype={
$0(){return this.a.atG(null)},
$S:0}
C.cvq.prototype={
$2(a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null
if(a5.b)x=a8.b
else{w=a8.b
x=w>=1100?(w-24)/3:(w-12)/2}w=a5.a
v=w.r.length
u=J.k_(v,y.l)
for(t=y.p,s=y.V,r=a5.c,q=a5.d,p=a5.f,o=a5.r,n=0;n<v;++n){m=w.r
l=m[n]
k=n===0?"DEVICE 1 (PRIMARY)":"DEVICE "+(n+1)+" (COMPARISON)"
j=D.pv[A.v.aL(n,8)]
m=m.length>2?new C.cvn(w,n):a6
i=C.O7(l.y,w.w)
if(i==null&&n<w.as.length){h=w.as[n]
g=J.a2(h)
if(g.gbt(h))i=g.ga8(h).b}g=new B.c1(16,16)
f=new B.c1(16,16)
e=new B.aI(B.r(A.j.S(255*(r?0.45:0.6)),j.j()>>>16&255,j.j()>>>8&255,j.j()&255),2,A.A,-1)
d=B.a([new B.aZ(0,A.a4,B.r(15,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.dq,10)],s)
a0=B.B(a6,a6,A.t,a6,a6,new B.D(j,a6,a6,a6,B.a([new B.aZ(0,A.a4,B.r(153,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.M,6)],s),a6,A.aX),a6,10,a6,a6,a6,a6,a6,10)
k=B.E(B.a([a0,A.a1,B.d(k,a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,1,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.m,0,a6,a6)
a0=B.r(31,j.j()>>>16&255,j.j()>>>8&255,j.j()&255)
a1=new B.c1(6,6)
j=B.a([B.B(a6,B.E(B.a([B.d("Change",a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),A.av,B.ai(A.hd,j,a6,a6,16)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a0,a6,a6,new B.ea(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.eM,a6,a6,a6)],t)
if(m!=null){a0=new B.c1(6,6)
a1=new B.c1(6,6)
A.f.B(j,B.a([A.ad,B.bW(!1,new B.ea(a0,a0,a0,a0),!0,B.B(a6,D.aLj,A.t,a6,a6,new B.D(B.r(A.j.S(25.5),A.bW.j()>>>16&255,A.bW.j()>>>8&255,A.bW.j()&255),a6,a6,new B.ea(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.fO,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,m,a6,a6,a6,a6,a6,a6,a6)],t))}m=B.a([B.E(B.a([k,B.E(j,A.r,A.k,A.J,0,a6,a6)],t),A.r,A.aF,A.m,0,a6,a6),A.ae],t)
k=B.d(l.d,a6,1,A.a2,a6,a6,new B.K(!0,p,a6,a6,a6,a6,18,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
j=B.ai(A.m3,o,a6,a6,14)
a0=l.r
if(!(a0.length!==0)){a0=l.w
a0=a0.length!==0?a0:"Active Weather Node"}j=B.E(B.a([j,A.av,new B.du(1,A.c7,B.d(a0,a6,1,A.a2,a6,a6,new B.K(!0,o,a6,a6,a6,a6,12,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),a6)],t),A.r,A.k,A.m,0,a6,a6)
a0=C.Sd(w.w)
a0=B.d("LIVE "+a0.toUpperCase(),a6,a6,a6,a6,a6,new B.K(!0,o,a6,a6,a6,a6,10,A.B,a6,0.5,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
a1=i!=null?A.j.P(i,1)+" "+C.zm(w.w):"Updating..."
a0=B.L(B.a([a0,A.bv,B.d(a1,a6,a6,a6,a6,a6,new B.K(!0,p,a6,a6,a6,a6,16,A.bd,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.D,a6,A.k,A.m,0,A.y)
l=l.x
if(l)a1=r?B.r(38,A.cY.j()>>>16&255,A.cY.j()>>>8&255,A.cY.j()&255):A.oE
else a1=r?B.r(51,A.bl.j()>>>16&255,A.bl.j()>>>8&255,A.bl.j()&255):A.iu
a2=new B.c1(6,6)
a3=B.ai(N.Sy,l?A.cY:A.bl,a6,a6,8)
a4=l?"ONLINE":"OFFLINE"
if(l)l=r?A.cY:A.oA
else l=A.bl
A.f.B(m,B.a([k,A.b_,j,I.oM,B.E(B.a([a0,B.B(a6,B.E(B.a([a3,A.ad,B.d(a4,a6,a6,a6,a6,a6,new B.K(!0,l,a6,a6,a6,a6,10,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a1,a6,a6,new B.ea(a2,a2,a2,a2),a6,a6,A.z),a6,a6,a6,a6,A.eM,a6,a6,a6)],t),A.r,A.aF,A.m,0,a6,a6)],t))
u[n]=new B.cH(x,a6,B.bW(!1,new B.ea(g,g,g,g),!0,B.B(a6,B.L(m,A.D,a6,A.k,A.m,0,A.y),A.t,a6,a6,new B.D(q,a6,new B.dQ(e,e,e,e),new B.ea(f,f,f,f),d,a6,A.z),a6,a6,a6,a6,A.jZ,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,new C.cvo(w,n),a6,a6,a6,a6,a6,a6,a6),a6)}return B.cE(A.a5,u,A.bx,A.Y,A.a5,12,12)},
$S:107}
C.cvo.prototype={
$0(){return this.a.atG(this.b)},
$S:0}
C.cvn.prototype={
$0(){return this.a.bmr(this.b)},
$S:0}
C.cve.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcG(v).at
x.toString
v=A.f.gcG(v).Q
v.toString
w.jF(A.j.bk(x-200,0,v),A.ew,A.eK)}},
$S:0}
C.cvf.prototype={
$1(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=p.a,m=n.w===d,l=B.n(20)
if(m)x=A.bz
else x=p.b?p.c:A.i
w=B.n(20)
if(m)v=A.fk
else v=p.b?A.bb:A.eH
v=B.ag(v,A.A,m?1.5:1)
u=m?B.a([new B.aZ(0,A.a4,B.r(A.j.S(76.5),A.fk.j()>>>16&255,A.fk.j()>>>8&255,A.fk.j()&255),A.cF,8)],y.V):o
t=B.d(C.de4(d),o,o,o,o,o,A.lf,o,o,o)
s=C.Sd(d)
r=m?A.B:A.a8
if(m)q=A.i
else q=p.b?A.i:A.d9
r=B.d(s,o,o,o,o,o,B.l(o,o,q,o,o,o,o,o,o,o,o,12,o,o,r,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
q=C.zm(d)
if(m)s=B.r(217,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255)
else s=p.b?A.c9:A.dk
return new B.ad(A.lS,B.f_(!1,A.au,!0,o,B.bW(!1,l,!0,B.hZ(B.E(B.a([t,A.ad,r,A.av,B.d("("+q+")",o,o,o,o,o,B.l(o,o,s,o,o,o,o,o,o,o,o,11,o,o,A.aM,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,A.k,A.J,0,o,o),o,A.b9,new B.D(x,o,v,w,u,o,A.z),A.QD,o,o,o,o,A.na,o,o,o),o,!0,o,o,o,o,o,o,o,o,o,o,o,new C.cvd(n,d),o,o,o,o,o,o,o),A.t,A.K,0,o,o,o,o,o,A.cE),o)},
$S:z+17}
C.cvd.prototype={
$0(){var x=this.a
x.t(new C.cvc(x,this.b))
x.qL()},
$S:0}
C.cvc.prototype={
$0(){this.a.w=this.b},
$S:0}
C.cvg.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcG(v).at
x.toString
v=A.f.gcG(v).Q
v.toString
w.jF(A.j.bk(x+200,0,v),A.ew,A.eK)}},
$S:0}
C.cva.prototype={
$0(){var x=this.a
if(x.y)x.t(new C.cv9(x))},
$S:0}
C.cv9.prototype={
$0(){return this.a.y=!1},
$S:0}
C.cvb.prototype={
$0(){var x=this.a
if(!x.y)x.t(new C.cv8(x))},
$S:0}
C.cv8.prototype={
$0(){return this.a.y=!0},
$S:0}
C.cvT.prototype={
$0(){if(!this.b){var x=this.a
x.t(new C.cvS(x,this.c))
x.qL()}},
$S:0}
C.cvS.prototype={
$0(){return this.a.x=this.b},
$S:0}
C.cv7.prototype={
$1(d){return J.eN(d)},
$S:z+5}
C.cvr.prototype={
$2(d,e){return d.a},
$S:z+18}
C.cvs.prototype={
$2(d,e){return d.b},
$S:z+19}
C.cvk.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.cvl.prototype={
$2(d,e){var x=d.b
x.toString
return x},
$S:z+7}
C.cvm.prototype={
$2(d,e){var x=d.c
x.toString
return x},
$S:z+7}
C.cDm.prototype={
$1(d){var x=this
switch(d){case"All":return"All ("+J.as(x.b.a.c)+")"
case"ANNAM":return"ANNAM ("+x.a.c+")"
case"Partnership":return"Partnership ("+x.a.b+")"
case"Testing":return"Testing ("+x.a.a+")"
default:return d}},
$S:7}
C.cDn.prototype={
$2(d,e){var x
if(e==="All")return!0
if(e==="Testing")return B.n1(d.c)
if(e==="ANNAM"){x=d.c
return B.pi(x)&&!B.n1(x)}if(e==="Partnership"){x=d.c
return!B.pi(x)&&!B.n1(x)}return!0},
$S:z+20}
C.cDh.prototype={
$1(d){var x=this.a,w=this.b.$2(d,x.e),v=x.d.toLowerCase(),u=v.length===0||A.d.m(d.d.toLowerCase(),v)||A.d.m(d.c.toLowerCase(),v)||A.d.m(d.r.toLowerCase(),v)||A.d.m(d.w.toLowerCase(),v)
return w&&u},
$S:z+0}
C.cDi.prototype={
$0(){B.aD(this.a,!1).aP(null)
return null},
$S:0}
C.cDj.prototype={
$1(d){var x=this.a
x.t(new C.cDg(x,d))},
$S:6}
C.cDg.prototype={
$0(){return this.a.d=this.b},
$S:0}
C.cDk.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.a,o=p.e===d,n=B.n(24)
if(o)x=r.b?D.arT:A.d9
else x=A.K
w=B.n(24)
if(o)v=A.K
else v=r.b?B.r(89,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.dG
v=B.ag(v,A.A,1)
u=y.p
t=B.a([],u)
if(o)A.f.B(t,B.a([E.GJ,A.ad],u))
u=r.c.$1(d)
if(o)s=A.i
else s=r.b?A.i:A.ce
t.push(B.d(u,q,q,q,q,q,B.l(q,q,s,q,q,q,q,q,q,q,q,13,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q))
return new B.ad(D.az_,B.f_(!1,A.au,!0,q,B.bW(!1,n,!0,B.hZ(B.E(t,A.r,A.k,A.J,0,q,q),q,A.b9,new B.D(x,q,v,w,q,q,A.z),D.ED,q,q,q,q,A.wC,q,q,q),q,!0,q,q,q,q,q,q,q,q,q,q,q,new C.cDf(p,d),q,q,q,q,q,q,q),A.t,A.K,0,q,q,q,q,q,A.cE),q)},
$S:181}
C.cDf.prototype={
$0(){var x=this.a
x.t(new C.cDd(x,this.b))},
$S:0}
C.cDd.prototype={
$0(){return this.a.e=this.b},
$S:0}
C.cDl.prototype={
$2(d,e){var x,w,v,u,t,s=this,r=null,q=s.b[e],p=s.a,o=p.a,n=o.d
n=n==null?r:n.c
x=n===q.c
n=B.n(10)
o=o.r
o=B.r(31,o.j()>>>16&255,o.j()>>>8&255,o.j()&255)
w=q.x
v=w?B.r(38,A.cY.j()>>>16&255,A.cY.j()>>>8&255,A.cY.j()&255):B.r(38,A.bl.j()>>>16&255,A.bl.j()>>>8&255,A.bl.j()&255)
v=B.B(r,B.ai(A.k3,w?A.cY:A.bl,r,r,20),A.t,r,r,new B.D(v,r,r,r,r,r,A.aX),r,36,r,r,r,r,r,36)
u=B.d(q.d,r,r,r,r,r,B.l(r,r,s.c,r,r,r,r,r,r,r,r,14,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=q.f
w=w.length!==0?w:"Weather Node"
t=q.r
t=t.length!==0?t:q.w
t=B.d(w+"  \u2022  "+t,r,r,r,r,r,B.l(r,r,s.d,r,r,r,r,r,r,r,r,12,r,r,r,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=x?B.ai(A.ja,p.a.r,r,r,20):r
return B.eZ(!1,r,r,r,!0,r,r,r,!0,r,v,r,r,r,r,new C.cDe(p,q),x,r,o,new B.aO(n,A.G),r,r,t,r,u,r,w,r)},
$S:63}
C.cDe.prototype={
$0(){return this.a.a.bGh(0,this.b)},
$S:0};(function installTearOffs(){var x=a._instance_2u,w=a._instance_0u
var v
x(v=C.agX.prototype,"gb__","b_0",11)
w(v,"gbfT","EL",4)
w(v,"gbh_","qL",4)
w(v,"gbqq","bqr",12)
w(v,"gbgZ","V_",4)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.k,[C.kV,C.m7,C.rk,C.b54])
w(C.og,B.Ed)
x(B.lH,[C.bBJ,C.bBI,C.bBE,C.bBF,C.bBn,C.bBp,C.bBo,C.bBm,C.bBq,C.bBr,C.bBs,C.bBw,C.bBz,C.bBA,C.bBC,C.bBD,C.bBu,C.bBM,C.bBN,C.cvV,C.cvB,C.cvG,C.cvI,C.cvJ,C.cvK,C.cvL,C.cvM,C.cvv,C.cvw,C.cvR,C.cvQ,C.cvN,C.cuX,C.cuZ,C.cv0,C.cv2,C.cv4,C.cv5,C.cvt,C.cvf,C.cv7,C.cvk,C.cDm,C.cDh,C.cDj,C.cDk])
x(B.ry,[C.bBK,C.bBG,C.bBx,C.bBy,C.bBB,C.bBt,C.bBv,C.cvq,C.cvr,C.cvs,C.cvl,C.cvm,C.cDn,C.cDl])
x(B.am,[C.GW,C.Q5])
x(B.ao,[C.agX,C.aUl])
x(B.qa,[C.cvz,C.cvA,C.cvF,C.cvH,C.cvC,C.cvD,C.cvE,C.cvu,C.cvx,C.cvy,C.cvW,C.cvO,C.cvP,C.cvU,C.cuY,C.cv_,C.cv1,C.cv3,C.cv6,C.cvh,C.cvi,C.cvj,C.cvp,C.cvo,C.cvn,C.cve,C.cvd,C.cvc,C.cvg,C.cva,C.cv9,C.cvb,C.cv8,C.cvT,C.cvS,C.cDi,C.cDg,C.cDf,C.cDd,C.cDe])})()
B.vd(b.typeUniverse,JSON.parse('{"og":{"M":[]},"Q5":{"am":[],"m":[]},"GW":{"am":[],"m":[]},"agX":{"ao":["GW"]},"aUl":{"ao":["Q5"]}}'))
var y=(function rtii(){var x=B.al
return{F:x("rk"),e:x("m7"),k:x("aj"),A:x("I<rk>"),V:x("I<aZ>"),D:x("I<jA<@,@>>"),o:x("I<m7>"),G:x("I<Q<m7>>"),K:x("I<P<aj,a9>>"),t:x("I<P<c,@>>"),B:x("I<kV>"),s:x("I<c>"),p:x("I<m>"),n:x("I<a9>"),Y:x("Q<m7>"),E:x("Q<P<c,@>>"),T:x("Q<kV>"),j:x("Q<@>"),P:x("P<c,@>"),M:x("H<og,ad>"),b:x("H<c,ad>"),X:x("H<c,an<hx>>"),w:x("kn"),z:x("nz"),q:x("hx"),m:x("kV"),N:x("c"),C:x("ws"),U:x("e2<a9>"),l:x("m"),i:x("a9"),I:x("@"),r:x("d0"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.ajn=new B.F6(null,null)
D.alE=new B.aA(0,280,0,1/0)
D.MV=new B.aA(26,1/0,36,1/0)
D.NR=new B.iS(null,null,null,null,null,A.fk,null,null,null,null)
D.cb2=new B.R("Aligning telemetry streams...",null,H.Kn,null,null,null,null,null,null,null,null)
D.bHa=x([D.NR,A.ae,D.cb2],y.p)
D.aw3=new B.iG(A.ag,A.k,A.J,A.r,null,A.y,null,0,D.bHa,null)
D.aqa=new B.eT(A.a9,null,null,D.aw3,null)
D.c9e=new B.R("No historical telemetry points found for this range.",null,E.Kr,null,null,null,null,null,null,null,null)
D.aqd=new B.eT(A.a9,null,null,D.c9e,null)
D.arC=new B.z(1,0.9568627450980393,0.9686274509803922,0.984313725490196,A.w)
D.arM=new B.z(1,0.11764705882352941,0.22745098039215686,0.37254901960784315,A.w)
D.arQ=new B.z(1,0.11764705882352941,0.1803921568627451,0.23921568627450981,A.w)
D.arT=new B.z(1,0.3333333333333333,0.37254901960784315,0.42745098039215684,A.w)
D.atH=new B.z(1,0.054901960784313725,0.10196078431372549,0.1411764705882353,A.w)
D.oF=new C.og(0,"temperature")
D.rG=new C.og(1,"humidity")
D.PG=new C.og(2,"pressure")
D.axO=new B.i2(10,0.8,null,null,null,A.cv,null)
D.axQ=new B.i2(10,1,null,null,null,A.cJ,null)
D.ED=new B.c3(16e4)
D.az_=new B.ac(0,0,10,0)
D.aLj=new B.a1(A.dV,14,A.al,null,null,null)
D.aLl=new B.a1(F.GA,16,null,null,null,null)
D.aOD=new B.a1(A.t4,20,null,null,null,null)
D.aPZ=new B.a1(E.Sq,16,null,null,null,null)
D.aQ6=new B.a1(M.Gs,54,A.bR,null,null,null)
D.aQc=new B.a1(A.G4,20,null,null,null,null)
D.bCe=x(["https://d1b09mxwt0ho4j.cloudfront.net/default/WS_Device_Activity","https://whnmva5pb4.execute-api.us-east-1.amazonaws.com/default/WS_Latest_Api"],y.s)
D.pv=x([A.fk,A.cY,A.De,A.Dr,A.Pz,A.lB,E.Dh,A.rb],B.al("I<z>"))
D.bEt=x([],y.o)
D.amA=new B.aZ(0,A.a4,A.dG,A.hl,8)
D.bFH=x([D.amA],y.V)
D.aw6=new C.og(3,"windSpeed")
D.aw7=new C.og(4,"rainfall")
D.aw8=new C.og(5,"solar")
D.aw9=new C.og(6,"heatIndex")
D.awa=new C.og(7,"dewPoint")
D.awb=new C.og(8,"deltaT")
D.awc=new C.og(9,"battery")
D.bG4=x([D.oF,D.rG,D.PG,D.aw6,D.aw7,D.aw8,D.aw9,D.awa,D.awb,D.awc],B.al("I<og>"))
D.bLs=new B.A0(!1,7,7,null,A.iw,A.i,1,null)
D.bLt=new B.A0(!1,4,4,null,A.iw,null,2,null)
D.c1K=new B.K(!0,A.d9,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c2i=new B.K(!0,A.dT,null,null,null,null,11.5,A.a8,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.aui=new B.z(1,0.7058823529411765,0.3254901960784314,0.03529411764705882,A.w)
D.c3g=new B.K(!0,D.aui,null,null,null,null,11.5,A.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c9i=new B.R("Add Device",null,A.dB,null,null,null,null,null,null,null,null)
D.ca8=new B.R("Swap 1 & 2",null,A.li,null,null,null,null,null,null,null,null)})();(function staticFields(){$.d2m=B.a([],y.s)})()};
(a=>{a["9mgx/LNtUzMGmDdzLU3vuhCP6Y8="]=a.current})($__dart_deferred_initializers__);