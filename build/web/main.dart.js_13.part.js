((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,G,C={
Sc(d){switch(d.a){case 0:return"Temperature"
case 1:return"Humidity"
case 2:return"Atm Pressure"
case 3:return"Wind Speed"
case 4:return"Rainfall"
case 5:return"Solar / Light"
case 6:return"Heat Index"
case 7:return"Dew Point"
case 8:return"Delta T (Spray)"
case 9:return"Battery Voltage"}},
zk(d){switch(d.a){case 0:case 6:case 7:case 8:return"\xb0C"
case 1:return"%"
case 2:return"hPa"
case 3:return"m/s"
case 4:return"mm"
case 5:return"W/m\xb2"
case 9:return"V"}},
ddN(d){switch(d.a){case 0:return"\ud83c\udf21\ufe0f"
case 1:return"\ud83d\udca7"
case 2:return"\u23f1\ufe0f"
case 3:return"\ud83d\udca8"
case 4:return"\ud83c\udf27\ufe0f"
case 5:return"\u2600\ufe0f"
case 6:return"\ud83d\udd25"
case 7:return"\u2744\ufe0f"
case 8:return"\ud83c\udfaf"
case 9:return"\ud83d\udd0b"}},
bBB(){var x=0,w=B.w(y.T),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9
var $async$bBB=B.x(function(c1,c2){if(c1===1){t.push(c2)
x=u}for(;;)switch(x){case 0:u=4
x=7
return B.d(B.dV(new B.H(D.bBR,new C.bBD(),y.X),!1,y.q),$async$bBB)
case 7:s=c2
r=B.a([],y.t)
for(a8=J.ar(s),a9=y.P;a8.q();){q=a8.gD(a8)
if(q.b===200)try{b0=q
p=A.a0.am(0,B.bD(B.bC(b0.e)).am(0,b0.w))
o=J.i(p,"devices")
if(o!=null&&J.ct(o))J.mM(r,J.hr(o,a9))}catch(c0){}}n=B.J(y.N,y.m)
m=new B.aj(Date.now(),0,!1)
for(a8=r,a9=a8.length,b2=0;b2<a8.length;a8.length===a9||(0,B.T)(a8),++b2){l=a8[b2]
b0=J.i(l,"deviceid#topic")
b3=b0==null?null:J.o(b0)
k=b3==null?"":b3
b0=J.i(l,"DeviceId")
if(b0==null)b0=J.i(l,"Device_ID")
if(b0==null)b0=J.i(l,"ANNAM_ID")
if(b0==null){b0=k
b4=J.a1(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.ia(k,"#")[0]:k}j=J.o(b0)
i=B.cOB(l)
if(J.as(i)===0)continue
h=i.toUpperCase()
if(J.j(h,"TS018")||J.j(h,"ANNAM001"))continue
g=B.eK(i)
b0=J.i(l,"Topic")
if(b0==null)b0=J.i(l,"topic")
if(b0==null){b0=k
b4=J.a1(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.ia(k,"#")[1]:""}f=A.d.F(J.o(b0))
e=B.qi(f)
d=J.as(f)!==0&&!J.j(f,"Unknown")?f:A.f.ga8(B.ol(i).split("#"))
a0=null
b0=J.i(l,"TimeStamp_IST")
if(b0==null)b0=J.i(l,"TimeStamp")
if(b0==null)b0=J.i(l,"Time_Stamp")
b6=b0==null?J.i(l,"human_time"):b0
a1=b6==null?J.i(l,"timestamp"):b6
if(a1!=null){a0=B.jE(J.o(a1))
if(a0==null)try{a0=B.bb("yyyy-MM-dd HH:mm:ss",null).hj(J.o(a1),!1,!1)}catch(c0){}}if(a0!=null){b0=m
b4=a0
b5=b0.a
b7=b4.a
b8=A.v.bB(b0.b-b4.b+1000*(b5-b7),36e8)<=2}else b8=!1
a2=b8
a3=B.bgx(l)
b0=J.i(l,"State")
if(b0==null)b0=J.i(l,"state")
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
J.JB(a6,new C.bBE())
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
return B.v($async$bBB,w)},
bBF(d,e){return C.dmX(d,e)},
dmX(b0,b1){var x=0,w=B.w(y.E),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$bBF=B.x(function(b2,b3){if(b2===1){t.push(b3)
x=u}for(;;)switch(x){case 0:a8=B.b8X(b1)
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
break}i=B.bb("dd-MM-yyyy",null)
h=i.b1(j)
g=i.b1(k)
f=a8.c
if(b0==="7days"&&a8.d!=null){e=a8.d
e.toString
f=e}else if(b0==="30days"&&a8.e!=null){e=a8.e
e.toString
f=e}if(f.length===0){v=B.a([],y.t)
x=1
break}e=B.ax("[^0-9]",!0,!1,!1)
d=B.c8(B.aN(b1,e,""),null)
if(d==null)d=1
if(A.d.u(b1,"AWS_"))a0=A.d.bd(b1,4)
else{e=B.ax("^[A-Za-z]{2}",!0,!1,!1)
a0=e.b.test(b1)?A.d.bd(b1,2):b1}e=B.ax("^\\d+$",!0,!1,!1)
if(e.b.test(a0))a0=A.v.k(B.bZ(a0,null,null))
if(A.d.u(b1.toUpperCase(),"AT"))a0="AWS_Testing_"+d
else if(A.d.u(b1,"KR")||A.d.u(b1,"PJ")||A.d.m(b1,"Punjab")||A.d.m(b1,"ANNAM-PB")||A.d.m(b1,"ANNAM-KL"))a0=A.v.k(d)
else if(A.d.u(b1.toUpperCase(),"SH")||A.d.u(b1.toUpperCase(),"SOBHA"))a0=A.v.k(d!==0?d:1)
a1=A.d.aM(A.v.k(d),3,"0")
a2=A.d.aM(A.v.k(d),2,"0")
e=B.bb("MMM",null).b1(k)
a3=B.bb("yyyy-MM-dd",null).b1(j)
a4=B.bb("yyyy-MM-dd",null).b1(k)
a5=B.aN(f,"{deviceId}",a0)
a5=B.aN(a5,"{deviceIdPadded}",a1)
a5=B.aN(a5,"{deviceIdPadded2}",a2)
e=B.aN(a5,"{monthAbbr}",e.toLowerCase())
e=B.aN(e,"{deviceName}",b1)
e=B.aN(e,"{strDeviceId}",b1)
a5=b1==="CP001"?"1":"3"
e=B.aN(e,"{cpDeviceId}",a5)
e=B.aN(e,"{startdate}",h)
e=B.aN(e,"{enddate}",g)
e=B.aN(e,"{startdate_yyyy_mm_dd}",a3)
e=B.aN(e,"{enddate_yyyy_mm_dd}",a4)
a5=A.v.k(B.aJ(k))
e=B.aN(e,"{year}",a5)
a5=A.v.k(B.aR(k))
s=B.aN(e,"{month}",a5)
u=4
r=J.h0(s,"?")?"&":"?"
q=B.f(s)+B.f(r)+"t="+Date.now()
x=7
return B.d(B.d9(B.bg(q,0,null),null).dq(0,A.kH),$async$bBF)
case 7:p=b3
if(p.b===200){e=p
o=A.a0.am(0,B.bD(B.bC(e.e)).am(0,e.w))
if(y.j.b(o)){e=J.hr(o,y.P)
v=e
x=1
break}else{e=y.P
if(e.b(o)){a5=J.i(o,"items")
a6=a5==null?J.i(o,"sensor_data_items"):a5
n=a6==null?J.i(o,"weather_items"):a6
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
return B.v($async$bBF,w)},
dmZ(d){var x,w,v,u,t,s,r,q=null
if(d==null)return q
x=A.d.F(J.o(d))
if(J.as(x)===0)return q
v=B.c8(x,q)
if(v!=null&&J.as(x)>=10){if(J.as(x)===10)return new B.aj(B.eg(v*1000,0,!1),0,!1)
return new B.aj(B.eg(v,0,!1),0,!1)}u=["yyyy-MM-dd HH:mm:ss","dd-MM-yyyy HH:mm:ss","dd/MM/yyyy HH:mm:ss","yyyy-MM-ddTHH:mm:ss","yyyy-MM-dd hh:mm a","yyyy/MM/dd,HH:mm:ss","yyyy-MM-dd","dd-MM-yyyy"]
for(t=0;t<8;++t){w=u[t]
try{s=B.bb(w,q).hj(x,!1,!1)
return s}catch(r){}}return B.jE(x)},
O5(d,e){var x,w,v,u,t,s,r=new C.bBy(),q=new C.bBz(d,r)
switch(e.a){case 0:return q.$1(B.a(["CurrentTemperature","current_temperature","Temperature","temperature","NowTemperature","now_temperature","temp","temp_c","AverageTemperature","DailyMaximumTemperature","MaximumTemperature","CorrectedTemp","CorrectedTemperature"],y.s))
case 1:return q.$1(B.a(["CurrentHumidity","current_humidity","Humidity","humidity","NowRelativeHumidity","now_relative_humidity","now_humidity","AverageHumidity","MaximumRelativeHumidity","CorrectedHumidity"],y.s))
case 2:return q.$1(B.a(["now_pressure","NowPressure","AtmPressure","CurrentPressure","pressure","Pressure","Average_Pressure","Maximum_Pressure"],y.s))
case 3:return q.$1(B.a(["NowWindSpeed","now_wind_speed","CurrentWindSpeed","WindSpeed","wind_speed","AverageWindSpeed","max_wind_gust"],y.s))
case 4:return q.$1(B.a(["Rainfall","rainfall","RainfallHourly","RainfallDaily","RainfallCumulative","RainLevel","RainfallHourlyComulative","RainfallDailyComulative"],y.s))
case 5:return q.$1(B.a(["now_light","Solar_Radiation","SolarRadiation","Radiation","LightIntensity","solar_radiation","PAR","lux"],y.s))
case 9:return q.$1(B.a(["BatteryVoltage","battery_voltage","voltage","Battery","PanelVoltage"],y.s))
case 7:q=J.a1(d)
x=q.h(d,"DewPoint")
w=r.$1(x==null?q.h(d,"dew_point"):x)
if(w!=null)return w
v=C.O5(d,D.oB)
u=C.O5(d,D.rB)
if(v!=null&&u!=null&&u>0){t=17.27*v/(237.7+v)+Math.log(u/100)
return 237.7*t/(17.27-t)}return null
case 6:q=J.a1(d)
x=q.h(d,"HeatIndex")
if(x==null)x=q.h(d,"Heat_Index_Feels_Like")
w=r.$1(x==null?q.h(d,"feels_like"):x)
if(w!=null)return w
v=C.O5(d,D.oB)
u=C.O5(d,D.rB)
if(v!=null&&u!=null){if(v<27)return v
s=v*9/5+32
return(-42.379+2.04901523*s+10.14333127*u-0.22475541*s*u-0.00683783*s*s-0.05481717*u*u+0.00122874*s*s*u+0.00085282*s*u*u-0.00000199*s*s*u*u-32)*5/9}return null
case 8:q=J.a1(d)
x=q.h(d,"DeltaT")
w=r.$1(x==null?q.h(d,"delta_t"):x)
if(w!=null)return w
v=C.O5(d,D.oB)
u=C.O5(d,D.rB)
if(v!=null&&u!=null)return v-(v*Math.atan(0.151977*Math.sqrt(u+8.313659))+Math.atan(v+u)-Math.atan(u-1.676331)+0.00391838*Math.pow(u,1.5)*Math.atan(0.023101*u)-4.686035)
return null}},
dmW(d,e){var x,w,v,u,t,s,r,q,p,o,n=B.a([],y.o)
for(x=J.ar(d),w=e===D.PD,v=e===D.oB,u=e===D.rB;x.q();){t=x.gD(x)
s=J.a1(t)
r=s.h(t,"TimeStamp_IST")
if(r==null)r=s.h(t,"TimeStamp")
if(r==null)r=s.h(t,"Time_Stamp")
if(r==null)r=s.h(t,"human_time")
if(r==null)r=s.h(t,"HumanTime")
q=r==null?s.h(t,"timestamp"):r
p=C.dmZ(q==null?s.h(t,"EpochTime"):q)
if(p==null)continue
o=C.O5(t,e)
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
n.push(new C.m7(p,o))}}A.f.cX(n,new C.bBA())
return n},
dmU(d,e){var x,w,v,u,t,s,r,q,p,o,n,m
if(e.length===0||A.f.e_(e,new C.bBh()))return B.a([],y.A)
x=new C.bBj(d)
w=B.a([],y.K)
v=y.k
u=B.b8(v)
for(t=e.length,s=y.i,r=0;r<e.length;e.length===t||(0,B.T)(e),++r){q=B.J(v,s)
for(p=J.ar(e[r]);p.q();){o=p.gD(p)
n=x.$1(o.a)
q.n(0,n,o.b)
u.C(0,n)}w.push(q)}m=B.N(u,u.$ti.i("ck.E"))
A.f.fS(m)
v=B.O(m).i("H<1,ri>")
v=B.N(new B.H(m,new C.bBi(w),v),v.i("aw.E"))
return v},
dmV(a2,a3,a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0=B.O(a2),a1=a0.i("a8<1>")
a0=a0.i("d3<1,a9>")
x=a0.i("F.E")
w=B.N(new B.d3(new B.a8(a2,new C.bBk(),a1),new C.bBl(),a0),x)
v=B.N(new B.d3(new B.a8(a2,new C.bBm(),a1),new C.bBq(),a0),x)
if(w.length!==0)A.f.cR(w,A.qK)
if(w.length!==0)A.f.cR(w,A.lr)
u=w.length!==0?A.f.cR(w,new C.bBr())/w.length:d
if(v.length!==0)A.f.cR(v,A.qK)
if(v.length!==0)A.f.cR(v,A.lr)
t=v.length!==0?A.f.cR(v,new C.bBs())/v.length:d
s=B.N(new B.a8(a2,new C.bBt(),a1),a1.i("F.E"))
r=d
if(s.length!==0){a0=B.O(s).i("H<1,a9>")
q=B.N(new B.H(s,new C.bBu(),a0),a0.i("aw.E"))
p=A.f.cR(q,new C.bBv())/q.length
new B.H(q,new C.bBw(),B.O(q).i("H<1,a9>")).cR(0,A.lr)
o=s.length
if(o>=3){n=new B.H(s,new C.bBx(),a0).cR(0,new C.bBn())/o
m=new B.H(s,new C.bBo(),a0).cR(0,new C.bBp())/o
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
C.zk(a5)
C.Sc(a5)}return new C.b50()},
dmY(d,e,f){var x,w,v,u,t,s,r,q,p=B.bb("yyyy-MM-dd HH:mm:ss",null),o=y.s,n=B.a(["Timestamp"],o)
A.f.B(n,new B.H(d,new C.bBG(e),B.O(d).i("H<1,c>")))
n.push("Spread ("+C.zk(e)+")")
n=A.f.aT(n,",")+"\n"
for(x=f.length,w=y.N,v=0;v<f.length;f.length===x||(0,B.T)(f),++v,n=r){u=f[v]
t=p.b1(u.a)
s=B.oz(d.length,new C.bBH(u),!0,w)
r=u.gaNG()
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
ri:function ri(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.e=g},
b50:function b50(){},
og:function og(d,e){this.a=d
this.b=e},
bBD:function bBD(){},
bBC:function bBC(d){this.a=d},
bBE:function bBE(){},
bBy:function bBy(){},
bBz:function bBz(d,e){this.a=d
this.b=e},
bBA:function bBA(){},
bBh:function bBh(){},
bBj:function bBj(d){this.a=d},
bBi:function bBi(d){this.a=d},
bBg:function bBg(d){this.a=d},
bBk:function bBk(){},
bBl:function bBl(){},
bBm:function bBm(){},
bBq:function bBq(){},
bBr:function bBr(){},
bBs:function bBs(){},
bBt:function bBt(){},
bBu:function bBu(){},
bBv:function bBv(){},
bBw:function bBw(){},
bBx:function bBx(){},
bBn:function bBn(){},
bBo:function bBo(){},
bBp:function bBp(){},
bBG:function bBG(d){this.a=d},
bBH:function bBH(d){this.a=d},
djf(d,e){return new C.GU(d,e,null)},
GU:function GU(d,e,f){this.c=d
this.d=e
this.a=f},
agU:function agU(d,e,f,g,h,i){var _=this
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
cvC:function cvC(){},
cvg:function cvg(d){this.a=d},
cvh:function cvh(d){this.a=d},
cvi:function cvi(d){this.a=d},
cvm:function cvm(d){this.a=d},
cvn:function cvn(d){this.a=d},
cvo:function cvo(d){this.a=d},
cvp:function cvp(d){this.a=d},
cvq:function cvq(d){this.a=d},
cvr:function cvr(){},
cvs:function cvs(){},
cvt:function cvt(d){this.a=d},
cvj:function cvj(d){this.a=d},
cvk:function cvk(d,e,f){this.a=d
this.b=e
this.c=f},
cvl:function cvl(d,e){this.a=d
this.b=e},
cvb:function cvb(d){this.a=d},
cvc:function cvc(d){this.a=d},
cvd:function cvd(d){this.a=d},
cve:function cve(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cvf:function cvf(d,e){this.a=d
this.b=e},
cvD:function cvD(d){this.a=d},
cvy:function cvy(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cvx:function cvx(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cvu:function cvu(d){this.a=d},
cvv:function cvv(d,e){this.a=d
this.b=e},
cvw:function cvw(d,e,f){this.a=d
this.b=e
this.c=f},
cvB:function cvB(d,e){this.a=d
this.b=e},
cuE:function cuE(){},
cuF:function cuF(d){this.a=d},
cuG:function cuG(){},
cuH:function cuH(d){this.a=d},
cuI:function cuI(){},
cuJ:function cuJ(d){this.a=d},
cuK:function cuK(){},
cuL:function cuL(d){this.a=d},
cuM:function cuM(){},
cuN:function cuN(){},
cuO:function cuO(d,e){this.a=d
this.b=e},
cva:function cva(){},
cuZ:function cuZ(d){this.a=d},
cv_:function cv_(d){this.a=d},
cv0:function cv0(d){this.a=d},
cv6:function cv6(d){this.a=d},
cv7:function cv7(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},
cv5:function cv5(d,e){this.a=d
this.b=e},
cv4:function cv4(d,e){this.a=d
this.b=e},
cuW:function cuW(d){this.a=d},
cuX:function cuX(d,e,f){this.a=d
this.b=e
this.c=f},
cuV:function cuV(d,e){this.a=d
this.b=e},
cuU:function cuU(d,e){this.a=d
this.b=e},
cuY:function cuY(d){this.a=d},
cuS:function cuS(d){this.a=d},
cuR:function cuR(d){this.a=d},
cuT:function cuT(d){this.a=d},
cuQ:function cuQ(d){this.a=d},
cvA:function cvA(d,e,f){this.a=d
this.b=e
this.c=f},
cvz:function cvz(d,e){this.a=d
this.b=e},
cuP:function cuP(){},
cv8:function cv8(){},
cv9:function cv9(){},
cv1:function cv1(){},
cv2:function cv2(){},
cv3:function cv3(){},
Q3:function Q3(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.a=j},
aUh:function aUh(){var _=this
_.d=""
_.e="All"
_.c=_.a=null},
cD3:function cD3(d,e){this.a=d
this.b=e},
cD4:function cD4(){},
cCZ:function cCZ(d,e){this.a=d
this.b=e},
cD_:function cD_(d){this.a=d},
cD0:function cD0(d){this.a=d},
cCY:function cCY(d,e){this.a=d
this.b=e},
cD1:function cD1(d,e,f){this.a=d
this.b=e
this.c=f},
cCX:function cCX(d,e){this.a=d
this.b=e},
cCV:function cCV(d,e){this.a=d
this.b=e},
cD2:function cD2(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cCW:function cCW(d,e){this.a=d
this.b=e}},D,H,I,F,K,L,E,M
J=c[1]
B=c[0]
A=c[2]
G=c[39]
C=a.updateHolder(c[4],C)
D=c[45]
H=c[13]
I=c[31]
F=c[40]
K=c[36]
L=c[14]
E=c[44]
M=c[33]
C.kV.prototype={}
C.m7.prototype={}
C.ri.prototype={
gaNG(){var x=y.U,w=B.N(new B.e1(this.e,x),x.i("F.E"))
if(w.length<2)return null
return A.f.cR(w,A.lr)-A.f.cR(w,A.qK)}}
C.b50.prototype={}
C.og.prototype={
J(){return"ComparisonParam."+this.b}}
C.GU.prototype={
aa(){var x=y.B
return new C.agU(B.a([],x),B.a([],x),D.oB,B.a([],y.G),B.a([],y.A),B.mw(0,null,null))}}
C.agU.prototype={
gax9(){var x=this.r
return x.length>1?x[1]:null},
p(){this.ay.p()
this.aF()},
aB(){var x=this
x.aL()
x.ch=B.Im(A.dr,x.gaZN(),!0,A.c9,A.lf,1.5,null,A.hQ,A.iI)
x.CW=B.Yt(!0,!1,!0,!0,!1,A.hR)
x.EJ()},
aZO(a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=null,a0=a2.e
if(a0==null||a0.a.length===0)return A.bl
x=a0.a
w=A.f.gT(x).a
if(w instanceof B.aj)v=w
else v=typeof w=="number"?new B.aj(B.eg(A.j.bi(w),0,!1),0,!1):d
if(v!=null)u=e.x===1?B.bb("HH:mm",d).b1(v):B.bb("dd MMM HH:mm",d).b1(v)
else{t=w==null?d:J.o(w)
u=t==null?"":t}s=B.a([],y.n)
t=y.p
r=B.a([],t)
for(q=a0.c,p=0;p<x.length;++p){o=x[p].b
n=p<q.length?q[p]:p
m=e.r
l=n<m.length?m[n].d:"Device "+(n+1)
k=D.pq[A.v.aK(n,8)]
m=o!=null
if(m)s.push(o)
j=B.B(d,d,A.t,d,d,new B.D(k,d,d,d,d,d,A.aV),d,8,d,d,d,d,d,8)
i=B.e(l+": ",d,d,d,d,d,D.c1g,d,d,d)
r.push(new B.ad(A.oQ,B.E(B.a([j,A.ad,i,B.e(m?A.j.P(o,2)+" "+C.zk(e.w):"--",d,d,d,d,d,E.nU,d,d,d)],t),A.r,A.k,A.J,0,d,d),d))}if(e.r.length===2&&s.length===2){h=s[0]-s[1]
x=h>0?"+":""
g=x+A.j.P(h,2)+" "+C.zk(e.w)
f="Diff (\u0394): "}else{g=d
f=g}x=B.n(8)
q=B.a([B.e(u,d,d,d,d,d,E.aep,A.b5,d,d),D.axz],t)
A.f.B(q,r)
if(f!=null&&g!=null)A.f.B(q,B.a([D.axx,B.E(B.a([B.e(f,d,d,d,d,d,D.c1P,d,d,d),B.e(g,d,d,d,d,d,D.c2M,d,d,d)],t),A.r,A.k,A.J,0,d,d)],t))
return B.f_(!1,A.at,!0,d,new B.dq(D.alu,B.cPo(B.B(d,B.L(q,A.br,d,A.k,A.J,0,A.y),A.t,d,d,new B.D(A.aT,d,d,x,D.bFi,d,A.z),d,d,d,d,A.dk,d,d,d),d),d),A.t,A.K,0,d,d,d,d,d,A.cE)},
v2(){var x=0,w=B.w(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m
var $async$v2=B.x(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:q=t.r
p=B.O(q).i("H<1,c>")
o=B.N(new B.H(q,new C.cvC(),p),p.i("aw.E"))
n=o
$.d24=n
v=3
x=6
return B.d(B.dW(),$async$v2)
case 6:s=e
x=7
return B.d(s.cG("StringList","comparison_selected_sensors",n),$async$v2)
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
return B.v($async$v2,w)},
EJ(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6
var $async$EJ=B.x(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:s.t(new C.cvg(s))
u=4
f={}
x=7
return B.d(C.bBB(),$async$EJ)
case 7:r=a8
if(s.c==null){x=1
break}if(J.eN(r)){s.t(new C.cvh(s))
x=1
break}e=y.B
f.a=B.a([],e)
d=s.a
a0=d.c==null
x=!a0||d.d!=null?8:10
break
case 8:q=!a0?J.tF(r,new C.cvi(s),new C.cvm(r)):J.f3(r)
if(s.a.d!=null)a1=J.tF(r,new C.cvn(s),new C.cvo(r))
else a1=J.as(r)>1?J.i(r,1):J.f3(r)
p=a1
f.a=B.a([q,p],e)
x=9
break
case 10:o=B.dM($.d24,!0,y.N)
x=J.as(o)===0?11:12
break
case 11:u=14
x=17
return B.d(B.dW(),$async$EJ)
case 17:n=a8
a2=n.Qg("comparison_selected_sensors")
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
l=J.eS(r,new C.cvp(m))
if(J.ct(l)&&!A.f.cw(f.a,new C.cvq(m)))f.a.push(J.f3(l))}case 9:if(f.a.length<2){k=J.eS(r,new C.cvr())
j=J.eS(r,new C.cvs())
i=J.ct(k)?J.f3(k):J.f3(r)
if(J.ct(j))p=J.f3(j)
else p=J.as(r)>1?J.i(r,1):J.f3(r)
h=p
if(i.c===h.c&&J.as(r)>1)h=J.tF(r,new C.cvt(i),new C.cvj(r))
f.a=B.a([i,h],e)}s.t(new C.cvk(f,s,r))
s.v2()
s.qL()
u=2
x=6
break
case 4:u=3
a6=t.pop()
g=B.W(a6)
if(s.c!=null)s.t(new C.cvl(s,g))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$EJ,w)},
qL(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g
var $async$qL=B.x(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:if(s.r.length<2){x=1
break}s.t(new C.cvb(s))
u=4
k=s.x
if(k===7)j="7days"
else j=k===30?"30days":"1day"
r=j
k=s.r
x=7
return B.d(B.dV(new B.H(k,new C.cvc(r),B.O(k).i("H<1,an<Q<P<c,@>>>>")),!1,y.E),$async$qL)
case 7:q=e
p=J.c2(q,new C.cvd(s),y.Y).aZ(0)
k=s.x
if(k===1)i=30
else i=k===7?60:120
o=i
n=C.dmU(B.cY(0,0,0,0,o,0),p)
k=s.r
m=C.dmV(n,k[0].d,k[1].d,s.w)
if(s.c!=null)s.t(new C.cve(s,p,n,m))
u=2
x=6
break
case 4:u=3
g=t.pop()
l=B.W(g)
if(s.c!=null)s.t(new C.cvf(s,l))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$qL,w)},
bqd(){var x=this
if(x.r.length<2)return
x.t(new C.cvD(x))
x.v2()
x.qL()},
atx(d){var x,w,v,u=this,t=u.c
t.toString
t=B.Z(t)
x=d==null
w=x?D.pq[A.v.aK(u.r.length,8)]:D.pq[A.v.aK(d,8)]
v=u.c
v.toString
B.cMH(A.K,new C.cvy(u,x,d,t.ax.a===A.a6,w),v,!0,null,!1,y.I)},
bme(d){var x=this
if(x.r.length<=2)return
x.t(new C.cvB(x,d))
x.v2()
x.qL()},
a4_(d){var x,w,v,u,t,s,r=this,q={}
if(J.eN(r.d))return
q.a=q.b=null
x=null
w=null
switch(d){case"punjab_kerala":x=q.b=J.tF(r.d,new C.cuE(),new C.cuF(r))
w=q.a=J.tF(r.d,new C.cuG(),new C.cuH(r))
break
case"campus_farm":x=q.b=J.tF(r.d,new C.cuI(),new C.cuJ(r))
w=q.a=J.tF(r.d,new C.cuK(),new C.cuL(r))
break
case"same_cluster":v=J.eS(r.d,new C.cuM()).aZ(0)
if(v.length>=2){u=v[0]
q.b=u
t=v[1]
q.a=t
w=t
x=u}else{s=J.eS(r.d,new C.cuN()).aZ(0)
if(s.length>=2){u=s[0]
q.b=u
t=s[1]
q.a=t
w=t
x=u}}break}if(x!=null&&w!=null){r.t(new C.cuO(q,r))
r.v2()
r.qL()}},
UV(){var x=0,w=B.w(y.H),v,u=this,t,s,r,q,p,o
var $async$UV=B.x(function(d,e){if(d===1)return B.t(e,w)
for(;;)switch(x){case 0:o=u.r
if(o.length<2||u.at.length===0){o=u.c
o.toString
B.cc(o,!0,"No aligned telemetry points available to export.","Export Notice")
x=1
break}t=B.O(o).i("H<1,c>")
s=B.N(new B.H(o,new C.cva(),t),t.i("aw.E"))
o=u.at
r=C.dmY(s,u.w,o)
o=C.Sc(u.w)
t=B.ax("\\s+",!0,!1,!1)
q=B.aN(o,t,"_")
o=u.r.length
t=""+u.x
p=u.c
p.toString
x=3
return B.d(B.Tr(p,r,"CloudSense_Compare_"+o+"_Devices_"+q+"_"+t+"d.csv","text/csv","CloudSense Multi-Station Weather Comparison ("+t+" Days)"),$async$UV)
case 3:case 1:return B.u(v,w)}})
return B.v($async$UV,w)},
I(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=B.dd(d,!0,y.C).a,m=B.aC(d,o,y.w).w.a.a<900,l=n?A.eG:D.arq,k=n?A.et:A.i,j=n?A.i:A.ch,i=n?A.X:A.bf,h=n?A.bb:A.bD
if(p.e)x=B.by(B.L(B.a([D.NP,A.as,B.e("Loading nationwide weather stations...",o,o,o,o,o,B.l(o,o,n?A.X:A.Z,o,o,o,o,o,o,o,o,15,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,o,A.k,A.J,0,A.y),o,o)
else{x=p.f
if(x!=null){w=B.e("Unable to load stations",o,o,o,o,o,B.l(o,o,n?A.i:A.Z,o,o,o,o,o,o,o,o,18,o,o,A.B,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
x=B.a([D.aPN,A.as,w,A.am,B.e(x,o,o,o,o,o,B.l(o,o,n?A.ca:A.ac,o,o,o,o,o,o,o,o,13,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),A.b5,o,o),A.bF],y.p)
x.push(B.dK(A.GL,E.aeW,p.gbfG(),B.c9(o,o,A.fj,o,o,o,o,o,o,A.u,o,o,o,o,o,o,o,o,o,o)))
x=B.by(new B.ad(A.e4,B.L(x,A.r,o,A.k,A.J,0,A.y),o),o,o)}else{x=p.aZ6(n)
w=m?12:32
v=p.aZq(n,m,k,h,j,i)
u=m?12:32
t=p.aYJ(n,k)
s=m?12:32
r=p.aXW(n,m,k,h)
q=m?12:32
q=B.btg(B.co(B.L(B.a([x,new B.ad(new B.ac(w,12,w,12),v,o),new B.ad(new B.ac(u,6,u,6),t,o),new B.ad(new B.ac(s,8,s,8),r,o),new B.ad(new B.ac(q,12,q,12),p.aXO(n,m,k,h,j),o),A.Az,A.RK],y.p),A.br,o,A.k,A.n,0,A.y),o,A.O,o,A.il,o,A.ag),A.fj,p.gbgN())
x=q}}return B.iJ(D.ajd,l,x,o,A.wJ,!1,o,o)},
aZ6(d){var x=this,w=null,v=d?D.ats:A.bD
return B.B(w,B.co(B.E(B.a([B.e("QUICK CONTRASTS:",w,w,w,w,w,B.l(w,w,d?A.c9:A.Oy,w,w,w,w,w,w,w,w,11,w,w,A.bd,w,w,!0,w,1,w,w,w,w,w,w),w,w,w),A.bX,x.a8D(d,"\ud83c\udf3e Punjab Plains vs Coastal Kerala",new C.cuZ(x)),A.a1,x.a8D(d,"\ud83c\udfeb Campus Hub vs Agricultural Field",new C.cv_(x)),A.a1,x.a8D(d,"\ud83d\udd2c Same Cluster Micro-Deviance",new C.cv0(x))],y.p),A.r,A.k,A.n,0,w,w),w,A.O,w,w,w,A.Y),A.t,v,w,w,w,w,w,w,A.jS,w,w,w)},
a8D(d,e,f){var x=null,w=B.e(e,x,x,x,x,x,x,x,x,x),v=d?D.arE:A.i,u=B.l(x,x,d?A.fV:A.bz,x,x,x,x,x,x,x,x,12,x,x,A.a8,x,x,!0,x,x,x,x,x,x,x,x),t=d?A.bb:A.eH
return B.cVd(v,0,w,u,f,x,new B.aO(B.n(16),A.G),new B.aI(t,1,A.A,-1))},
aZq(d,e,f,g,h,i){var x=this,w=null,v=B.e("Comparing "+x.r.length+" Devices",w,w,w,w,w,B.l(w,w,h,w,w,w,w,w,w,w,w,13,w,w,A.B,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),u=y.p,t=B.a([],u)
if(x.r.length>=2)t.push(B.nL(D.aL6,D.c9u,x.gbqc(),w))
t.push(A.a1)
t.push(B.dK(D.aPF,D.c8F,new C.cv6(x),B.c9(w,w,A.fj,w,w,w,w,w,w,A.i,w,w,A.dk,w,new B.aO(B.n(8),A.G),w,w,w,w,w)))
return B.L(B.a([B.E(B.a([v,B.E(t,A.r,A.k,A.J,0,w,w)],u),A.r,A.aG,A.n,0,w,w),A.aY,B.dN(new C.cv7(x,e,d,f,g,h,i))],u),A.D,w,A.k,A.n,0,A.y)},
aYJ(d,e){var x,w,v=this,u=null,t=d?A.X:A.Z
t=B.bB(t,D.MT,u,D.aPT,u,u,new C.cuW(v),A.az,u,u,"Slide Left",A.e0)
x=v.c
x.toString
x=B.t5(x).Mw(B.ef([A.cp,A.dy,A.dX],y.z))
w=y.M
w=B.N(new B.H(D.bFG,new C.cuX(v,d,e),w),w.i("aw.E"))
x=B.a7(B.HI(x,B.co(B.E(w,A.r,A.k,A.n,0,u,u),v.ay,A.O,u,A.mG,u,A.Y)),1,u)
w=d?A.X:A.Z
return B.E(B.a([t,x,B.bB(w,D.MT,u,D.aOm,u,u,new C.cuY(v),A.az,u,u,"Slide Right",A.e0)],y.p),A.r,A.k,A.n,0,u,u)},
aXW(d,e,f,g){var x,w,v,u=this,t=null,s=B.n(12),r=B.ah(g,A.A,1),q=y.p,p=B.E(B.a([B.e("TIME RANGE:",t,t,t,t,t,B.l(t,t,d?A.c9:A.fk,t,t,t,t,t,t,t,t,11,t,t,A.bd,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),A.aH,u.a8K(1,d,"24 Hours"),A.ad,u.a8K(7,d,"7 Days"),A.ad,u.a8K(30,d,"30 Days")],q),A.r,A.k,A.J,0,t,t),o=B.e("MODE:",t,t,t,t,t,B.l(t,t,d?A.c9:A.fk,t,t,t,t,t,t,t,t,11,t,t,A.bd,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),n=B.n(8),m=!u.y?B.r(51,A.fj.j()>>>16&255,A.fj.j()>>>8&255,A.fj.j()&255):A.K,l=B.n(8),k=!u.y
if(k)x=A.fj
else x=d?A.bb:A.eH
x=B.ah(x,A.A,1)
if(k)w=A.fj
else w=d?A.X:A.Z
w=B.ai(A.kT,w,t,t,16)
if(k)k=A.fj
else k=d?A.X:A.Z
l=B.f_(!1,A.at,!0,t,B.bW(!1,n,!0,B.hY(B.E(B.a([w,A.au,B.e("Timeline",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.b9,new B.D(m,t,x,l,t,t,A.z),D.Ey,t,t,t,t,A.f0,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cuS(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cE)
x=B.n(8)
n=u.y?B.r(51,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):A.K
m=B.n(8)
k=u.y
if(k)w=A.cX
else w=d?A.bb:A.eH
w=B.ah(w,A.A,1)
if(k)v=A.cX
else v=d?A.X:A.Z
v=B.ai(A.T_,v,t,t,16)
if(k)k=A.cX
else k=d?A.X:A.Z
m=B.E(B.a([o,A.aH,l,A.ad,B.f_(!1,A.at,!0,t,B.bW(!1,x,!0,B.hY(B.E(B.a([v,A.au,B.e("Scatter Correlation",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.b9,new B.D(n,t,w,m,t,t,A.z),D.Ey,t,t,t,t,A.f0,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cuT(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cE)],q),A.r,A.k,A.J,0,t,t)
o=d?D.arA:A.bz
return B.B(t,B.cH(A.ii,B.a([p,m,B.dK(F.U1,F.aeY,u.gbgM(),B.c9(t,t,o,t,t,t,t,t,t,A.i,t,t,A.dJ,t,new B.aO(B.n(8),A.G),t,t,t,A.dB,t))],q),A.cz,A.Y,A.a5,10,16),A.t,t,t,new B.D(f,t,r,s,t,t,A.z),t,t,t,t,A.jS,t,t,t)},
a8K(d,e,f){var x,w,v,u,t=null,s=this.x===d,r=B.n(8)
if(s)x=A.bz
else x=e?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rm
w=B.n(8)
v=s?A.B:A.aM
if(s)u=A.i
else u=e?A.X:A.jL
return B.bW(!1,r,!0,B.B(t,B.e(f,t,t,t,t,t,B.l(t,t,u,t,t,t,t,t,t,t,t,12,t,t,v,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),A.t,t,t,new B.D(x,t,t,w,t,t,A.z),t,t,t,t,A.rN,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cvA(this,s,d),t,t,t,t,t,t,t)},
aXO(d,e,f,g,h){var x,w,v,u,t,s,r=this,q=null,p=e?380:460,o=B.n(16),n=B.ah(g,A.A,1),m=B.a([new B.aZ(0,A.a4,B.r(10,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255),A.hk,10)],y.V)
if(r.y){x=r.r
x=x.length!==0?x[0]:q
x=x==null?q:x.d
if(x==null)x="Device 1"
w=r.gax9()
w=w==null?q:w.d
if(w==null)w="Device 2"
w="Correlation Scatter: "+x+" (X) vs "+w+" (Y)"
x=w}else{x=r.w
x="Synchronized Time-Series: "+C.Sc(x)+" ("+C.zk(x)+")"}w=y.p
x=B.a([B.e(x,q,q,q,q,q,B.l(q,q,h,q,q,q,q,q,q,q,q,e?13:15,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q)],w)
if(!r.y){v=r.r.length
u=J.jZ(v,y.l)
for(t=0;t<v;++t){s=r.r[t]
u[t]=B.E(B.a([B.B(q,q,A.t,q,q,new B.D(D.pq[A.v.aK(t,8)],q,q,q,q,q,A.aV),q,10,q,q,q,q,q,10),A.iP,B.e(s.d,q,q,q,q,q,I.AU,q,q,q)],w),A.r,A.k,A.J,0,q,q)}x.push(B.cH(A.a5,u,A.bx,A.Y,A.a5,6,8))}x=B.cH(A.ii,x,A.cz,A.Y,A.a5,8,12)
if(r.z)s=D.aq_
else{s=r.Q
if(s!=null)s=B.by(B.e(s,q,q,q,q,q,A.ae1,q,q,q),q,q)
else if(A.f.e_(r.as,new C.cuP()))s=D.aq2
else s=r.y?r.aZd(d,h):r.aZF(d,h)}return B.B(q,B.L(B.a([x,A.ae,B.a7(s,1,q)],w),A.D,q,A.k,A.n,0,A.y),A.t,q,q,new B.D(f,q,n,o,m,q,A.z),q,p,q,q,A.cm,q,q,q)},
aZF(d,e){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.x
if(l===1)x=B.bb("HH:mm",m)
else x=l===7?B.bb("MM/dd HH:mm",m):B.bb("MM/dd",m)
l=n.ch
l===$&&B.b()
w=n.CW
w===$&&B.b()
v=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
u=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
v=B.BQ(A.df,x,A.oX,!0,m,A.eJ,!0,A.e1,0,u,new B.lN(m,0.7,d?A.dh:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),A.iL,m,m,A.hN,A.iM,A.k2,new B.mU("Timestamp (IST)",v))
u=n.w
t=C.Sc(u)
u=C.zk(u)
s=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
r=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
u=B.qw(A.df,m,r,new B.lN(m,0.7,d?A.dh:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),m,m,A.hN,m,!1,new B.mU(t+" ("+u+")",s))
t=B.a([],y.D)
for(s=y.e,r=y.k,q=0;p=n.r,q<p.length;++q){o=n.as
o=q<o.length?o[q]:D.bE4
p=p[q]
t.push(L.aBy(D.pq[A.v.aK(q,8)],o,D.bL3,p.d,2.5,new C.cv8(),m,new C.cv9(),s,r))}return B.uR(A.i6,m,A.k1,A.cv,A.K,0.7,v,u,t,m,l,w)},
aZd(d,e){var x,w,v,u,t,s=this,r=null,q=s.at,p=B.O(q).i("a8<1>"),o=B.N(new B.a8(q,new C.cv1(),p),p.i("F.E"))
q=B.aCK(A.dr,r,3000,!0,r,r)
p=s.CW
p===$&&B.b()
x=s.r
x=x.length!==0?x[0]:r
x=x==null?r:x.d
if(x==null)x="Station A"
w=C.zk(s.w)
v=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
u=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
x=B.qw(A.df,r,u,new B.lN(r,0.7,d?A.dh:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hN,r,!1,new B.mU(x+" ["+w+"]",v))
w=s.gax9()
w=w==null?r:w.d
if(w==null)w="Station B"
v=C.zk(s.w)
u=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
t=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
return B.uR(A.i6,r,A.k1,A.cv,A.K,0.7,x,B.qw(A.df,r,t,new B.lN(r,0.7,d?A.dh:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hN,r,!1,new B.mU(w+" ["+v+"]",u)),B.a([H.d_v(A.DM,o,D.bL2,"Synchronized Observation",r,new C.cv2(),new C.cv3(),y.F,y.r)],y.D),q,r,p)}}
C.Q3.prototype={
aa(){return new C.aUh()},
bG3(d,e){return this.w.$1(e)}}
C.aUh.prototype={
I(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m={},l=o.a,k=l.e,j=k?A.et:A.i,i=k?A.i:A.ch,h=k?A.ca:A.bf
m.a=m.b=m.c=0
for(l=J.ar(l.c);l.q();){x=l.gD(l).c
if(B.n0(x))++m.a
else if(B.ph(x))++m.c
else ++m.b}w=B.a(["All","ANNAM","Partnership","Testing"],y.s)
v=J.eS(o.a.c,new C.cCZ(o,new C.cD4())).aZ(0)
l=B.aC(d,n,y.w).w
x=k?A.dw:A.eH
x=B.by(B.B(n,n,A.t,n,n,new B.D(x,n,n,B.n(2),n,n,A.z),n,4,n,n,n,n,n,48),n,n)
u=y.p
t=B.E(B.a([B.e(o.a.f,n,n,n,n,n,B.l(n,n,i,n,n,n,n,n,n,n,n,18,n,n,A.B,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),B.bB(i,n,n,A.xw,n,n,new C.cD_(d),n,n,n,n,n)],u),A.r,A.aG,A.n,0,n,n)
s=B.l(n,n,i,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
r=B.l(n,n,h,n,n,n,n,n,n,n,n,13,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
q=B.ai(A.dx,o.a.r,n,n,n)
p=k?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rm
s=B.d_(n,A.aq,!1,n,!0,A.U,n,B.d2(),n,n,n,n,n,n,2,B.d7(n,new B.bJ(4,B.n(12),A.G),n,A.lR,n,n,n,n,!0,n,n,n,n,n,n,p,!0,n,n,n,n,n,n,n,n,n,n,n,n,n,r,"Search by station name, ID, or district...",n,n,n,n,n,n,n,n,n,!0,!0,!1,n,q,n,n,n,n,n,n,n,n,n,n,n,n),A.O,!0,n,!0,n,!1,n,A.aK,n,n,n,n,n,n,n,n,1,n,n,!1,"\u2022",n,new C.cD0(o),n,n,n,!1,n,n,!1,n,!0,n,A.aw,n,n,n,n,n,n,n,n,n,n,n,s,!0,A.aj,n,A.aQ,n,n,n,n)
q=y.b
r=B.N(new B.H(w,new C.cD1(o,k,new C.cD3(m,o)),q),q.i("aw.E"))
r=B.co(B.E(r,A.r,A.k,A.n,0,n,n),n,A.O,n,A.mG,n,A.Y)
q=v.length
return B.B(n,B.L(B.a([x,A.as,t,A.ae,s,A.ae,r,E.Qv,B.a7(q===0?B.by(B.e("No matching stations found.",n,n,n,n,n,B.l(n,n,h,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),n,n):B.oy(new C.cD2(o,v,i,h),q,n,n,A.ag,!1),1,n)],u),A.D,n,A.k,A.n,0,A.y),A.t,n,n,new B.D(j,n,n,A.v6,n,n,A.z),n,l.a.b*0.85,n,n,A.azD,n,n,n)}}
var z=a.updateTypes(["V(kV)","kV()","a9(ri)","V(ri)","an<~>()","V(Q<m7>)","c(kV)","a9(ri,A)","A(kV,kV)","A(m7,m7)","ri(aj)","m(a0,wu)","~()","an<Q<P<c,@>>>(kV)","Q<m7>(Q<P<c,@>>)","Q3(a0)","~(kV)","ad(og)","aj(m7,A)","a9(m7,A)","V(kV,c)"])
C.bBD.prototype={
$1(d){return B.d9(B.bg(d,0,null),null).ei(new C.bBC(d))},
$S:96}
C.bBC.prototype={
$1(d){B.d1().$1("Error fetching station activity "+this.a+": "+B.f(d))
return B.w6('{"devices":[]}',500)},
$S:62}
C.bBE.prototype={
$2(d,e){var x=d.x
if(x!==e.x)return x?-1:1
return A.d.be(d.d,e.d)},
$S:z+8}
C.bBy.prototype={
$1(d){if(d==null)return null
if(typeof d=="number")return d
return B.b9(J.o(d))},
$S:440}
C.bBz.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o
for(x=d.length,w=this.a,v=J.a1(w),u=this.b,t=0;s=d.length,t<s;d.length===x||(0,B.T)(d),++t){r=d[t]
if(v.ar(w,r)&&v.h(w,r)!=null){q=u.$1(v.h(w,r))
if(q!=null)return q}}for(t=0;t<d.length;d.length===s||(0,B.T)(d),++t){p=d[t].toLowerCase()
for(x=v.geO(w),x=x.gao(x);x.q();){o=x.gD(x)
if(o.a.toLowerCase()===p&&o.b!=null){q=u.$1(o.b)
if(q!=null)return q}}}return null},
$S:1539}
C.bBA.prototype={
$2(d,e){return d.a.be(0,e.a)},
$S:z+9}
C.bBh.prototype={
$1(d){return J.eN(d)},
$S:z+5}
C.bBj.prototype={
$1(d){var x=A.v.bB(this.a.a,1000)
return new B.aj(B.eg(A.j.S(d.a/x)*x,0,!1),0,!1)},
$S:1540}
C.bBi.prototype={
$1(d){var x=this.a,w=B.O(x).i("H<1,a9?>"),v=B.N(new B.H(x,new C.bBg(d),w),w.i("aw.E"))
x=v.length
w=x!==0?v[0]:null
x=x>1?v[1]:null
return new C.ri(d,w,x,v)},
$S:z+10}
C.bBg.prototype={
$1(d){return J.i(d,this.a)},
$S:1541}
C.bBk.prototype={
$1(d){return d.b!=null},
$S:z+3}
C.bBl.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBm.prototype={
$1(d){return d.c!=null},
$S:z+3}
C.bBq.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBr.prototype={
$2(d,e){return d+e},
$S:15}
C.bBs.prototype={
$2(d,e){return d+e},
$S:15}
C.bBt.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.bBu.prototype={
$1(d){var x,w=d.b
w.toString
x=d.c
x.toString
return w-x},
$S:z+2}
C.bBv.prototype={
$2(d,e){return d+e},
$S:15}
C.bBw.prototype={
$1(d){return Math.abs(d)},
$S:1}
C.bBx.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBn.prototype={
$2(d,e){return d+e},
$S:15}
C.bBo.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBp.prototype={
$2(d,e){return d+e},
$S:15}
C.bBG.prototype={
$1(d){var x=this.a
return d+"_"+C.Sc(x)+" ("+C.zk(x)+")"},
$S:7}
C.bBH.prototype={
$1(d){var x=this.a.e,w=d<x.length?x[d]:null
x=w==null?null:A.j.P(w,2)
return x==null?"":x},
$S:114}
C.cvC.prototype={
$1(d){return d.c},
$S:z+6}
C.cvg.prototype={
$0(){var x=this.a
x.e=!0
x.f=null},
$S:0}
C.cvh.prototype={
$0(){var x=this.a
x.e=!1
x.f="No telemetry stations currently reporting. Please check network."},
$S:0}
C.cvi.prototype={
$1(d){var x=this.a.a.c
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cvm.prototype={
$0(){return J.f3(this.a)},
$S:z+1}
C.cvn.prototype={
$1(d){var x=this.a.a.d
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cvo.prototype={
$0(){var x=this.a,w=J.a1(x)
return w.gE(x)>1?w.h(x,1):w.gT(x)},
$S:z+1}
C.cvp.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cvq.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cvr.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"punjab")||A.d.u(d.c,"PJ")||A.d.m(d.r.toLowerCase(),"punjab")},
$S:z+0}
C.cvs.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"kerala")||A.d.u(d.c,"KR")||A.d.m(d.r.toLowerCase(),"kerala")},
$S:z+0}
C.cvt.prototype={
$1(d){return d.c!==this.a.c},
$S:z+0}
C.cvj.prototype={
$0(){return J.i(this.a,1)},
$S:z+1}
C.cvk.prototype={
$0(){var x=this.b
x.d=this.c
x.r=this.a.a
x.e=!1},
$S:0}
C.cvl.prototype={
$0(){var x=this.a
x.e=!1
x.f="Error loading stations: "+B.f(this.b)},
$S:0}
C.cvb.prototype={
$0(){var x=this.a
x.z=!0
x.Q=null},
$S:0}
C.cvc.prototype={
$1(d){return C.bBF(this.a,d.c)},
$S:z+13}
C.cvd.prototype={
$1(d){return C.dmW(d,this.a.w)},
$S:z+14}
C.cve.prototype={
$0(){var x=this.a
x.as=this.b
x.at=this.c
x.z=!1},
$S:0}
C.cvf.prototype={
$0(){var x=this.a
x.z=!1
x.Q="Failed to load telemetry series: "+B.f(this.b)},
$S:0}
C.cvD.prototype={
$0(){var x=this.a.r,w=x[0]
x[0]=x[1]
x[1]=w},
$S:0}
C.cvy.prototype={
$1(d){var x=this,w=x.a,v=w.d,u=x.b,t=u?null:w.r[x.c],s=u?"Add Device to Compare (#"+(w.r.length+1)+")":"Select Device #"+(x.c+1)
return new C.Q3(v,t,x.d,s,x.e,new C.cvx(w,d,u,x.c),null)},
$S:z+15}
C.cvx.prototype={
$1(d){var x,w=this
B.aF(w.b,!1).aR(null)
if(w.c){x=w.a
if(A.f.cw(x.r,new C.cvu(d))){x=x.c
x.toString
B.cc(x,!0,d.d+" is already in the comparison list.","Already Selected")
return}x.t(new C.cvv(x,d))}else{x=w.a
x.t(new C.cvw(x,w.d,d))}x.v2()
x.qL()},
$S:z+16}
C.cvu.prototype={
$1(d){return d.c===this.a.c},
$S:z+0}
C.cvv.prototype={
$0(){this.a.r.push(this.b)},
$S:0}
C.cvw.prototype={
$0(){this.a.r[this.b]=this.c},
$S:0}
C.cvB.prototype={
$0(){A.f.eJ(this.a.r,this.b)},
$S:0}
C.cuE.prototype={
$1(d){return A.d.u(d.c,"PJ")||A.d.m(d.w.toLowerCase(),"punjab")},
$S:z+0}
C.cuF.prototype={
$0(){return J.f3(this.a.d)},
$S:z+1}
C.cuG.prototype={
$1(d){return A.d.u(d.c,"KR")||A.d.m(d.w.toLowerCase(),"kerala")},
$S:z+0}
C.cuH.prototype={
$0(){return J.m0(this.a.d)},
$S:z+1}
C.cuI.prototype={
$1(d){return A.d.u(d.c,"CP")||A.d.m(d.f.toLowerCase(),"campus")||A.d.m(d.d,"CP")},
$S:z+0}
C.cuJ.prototype={
$0(){return J.f3(this.a.d)},
$S:z+1}
C.cuK.prototype={
$1(d){var x=d.c
return A.d.u(x,"PJ")||A.d.m(d.f.toLowerCase(),"agri")||A.d.u(x,"WJ")},
$S:z+0}
C.cuL.prototype={
$0(){return J.m0(this.a.d)},
$S:z+1}
C.cuM.prototype={
$1(d){return A.d.u(d.c,"PJ")},
$S:z+0}
C.cuN.prototype={
$1(d){return A.d.u(d.c,"KR")},
$S:z+0}
C.cuO.prototype={
$0(){var x=this.a,w=x.b
w.toString
x=x.a
x.toString
this.b.r=B.a([w,x],y.B)},
$S:0}
C.cva.prototype={
$1(d){return d.d},
$S:z+6}
C.cuZ.prototype={
$0(){return this.a.a4_("punjab_kerala")},
$S:0}
C.cv_.prototype={
$0(){return this.a.a4_("campus_farm")},
$S:0}
C.cv0.prototype={
$0(){return this.a.a4_("same_cluster")},
$S:0}
C.cv6.prototype={
$0(){return this.a.atx(null)},
$S:0}
C.cv7.prototype={
$2(a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null
if(a5.b)x=a8.b
else{w=a8.b
x=w>=1100?(w-24)/3:(w-12)/2}w=a5.a
v=w.r.length
u=J.jZ(v,y.l)
for(t=y.p,s=y.V,r=a5.c,q=a5.d,p=a5.f,o=a5.r,n=0;n<v;++n){m=w.r
l=m[n]
k=n===0?"DEVICE 1 (PRIMARY)":"DEVICE "+(n+1)+" (COMPARISON)"
j=D.pq[A.v.aK(n,8)]
m=m.length>2?new C.cv4(w,n):a6
i=C.O5(l.y,w.w)
if(i==null&&n<w.as.length){h=w.as[n]
g=J.a1(h)
if(g.gbt(h))i=g.ga8(h).b}g=new B.c1(16,16)
f=new B.c1(16,16)
e=new B.aI(B.r(A.j.S(255*(r?0.45:0.6)),j.j()>>>16&255,j.j()>>>8&255,j.j()&255),2,A.A,-1)
d=B.a([new B.aZ(0,A.a4,B.r(15,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.dp,10)],s)
a0=B.B(a6,a6,A.t,a6,a6,new B.D(j,a6,a6,a6,B.a([new B.aZ(0,A.a4,B.r(153,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.M,6)],s),a6,A.aV),a6,10,a6,a6,a6,a6,a6,10)
k=B.E(B.a([a0,A.a1,B.e(k,a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,1,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.n,0,a6,a6)
a0=B.r(31,j.j()>>>16&255,j.j()>>>8&255,j.j()&255)
a1=new B.c1(6,6)
j=B.a([B.B(a6,B.E(B.a([B.e("Change",a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),A.au,B.ai(A.hc,j,a6,a6,16)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a0,a6,a6,new B.e9(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.eM,a6,a6,a6)],t)
if(m!=null){a0=new B.c1(6,6)
a1=new B.c1(6,6)
A.f.B(j,B.a([A.ad,B.bW(!1,new B.e9(a0,a0,a0,a0),!0,B.B(a6,D.aL4,A.t,a6,a6,new B.D(B.r(A.j.S(25.5),A.bW.j()>>>16&255,A.bW.j()>>>8&255,A.bW.j()&255),a6,a6,new B.e9(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.fO,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,m,a6,a6,a6,a6,a6,a6,a6)],t))}m=B.a([B.E(B.a([k,B.E(j,A.r,A.k,A.J,0,a6,a6)],t),A.r,A.aG,A.n,0,a6,a6),A.ae],t)
k=B.e(l.d,a6,1,A.a2,a6,a6,new B.K(!0,p,a6,a6,a6,a6,18,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
j=B.ai(A.m2,o,a6,a6,14)
a0=l.r
if(!(a0.length!==0)){a0=l.w
a0=a0.length!==0?a0:"Active Weather Node"}j=B.E(B.a([j,A.au,new B.dt(1,A.c6,B.e(a0,a6,1,A.a2,a6,a6,new B.K(!0,o,a6,a6,a6,a6,12,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),a6)],t),A.r,A.k,A.n,0,a6,a6)
a0=C.Sc(w.w)
a0=B.e("LIVE "+a0.toUpperCase(),a6,a6,a6,a6,a6,new B.K(!0,o,a6,a6,a6,a6,10,A.B,a6,0.5,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
a1=i!=null?A.j.P(i,1)+" "+C.zk(w.w):"Updating..."
a0=B.L(B.a([a0,A.bv,B.e(a1,a6,a6,a6,a6,a6,new B.K(!0,p,a6,a6,a6,a6,16,A.bd,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.D,a6,A.k,A.n,0,A.y)
l=l.x
if(l)a1=r?B.r(38,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):A.oA
else a1=r?B.r(51,A.bk.j()>>>16&255,A.bk.j()>>>8&255,A.bk.j()&255):A.iu
a2=new B.c1(6,6)
a3=B.ai(D.aH5,l?A.cX:A.bk,a6,a6,8)
a4=l?"ONLINE":"OFFLINE"
if(l)l=r?A.cX:A.ow
else l=A.bk
A.f.B(m,B.a([k,A.b_,j,G.oI,B.E(B.a([a0,B.B(a6,B.E(B.a([a3,A.ad,B.e(a4,a6,a6,a6,a6,a6,new B.K(!0,l,a6,a6,a6,a6,10,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a1,a6,a6,new B.e9(a2,a2,a2,a2),a6,a6,A.z),a6,a6,a6,a6,A.eM,a6,a6,a6)],t),A.r,A.aG,A.n,0,a6,a6)],t))
u[n]=new B.cG(x,a6,B.bW(!1,new B.e9(g,g,g,g),!0,B.B(a6,B.L(m,A.D,a6,A.k,A.n,0,A.y),A.t,a6,a6,new B.D(q,a6,new B.dQ(e,e,e,e),new B.e9(f,f,f,f),d,a6,A.z),a6,a6,a6,a6,A.kM,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,new C.cv5(w,n),a6,a6,a6,a6,a6,a6,a6),a6)}return B.cH(A.a5,u,A.bx,A.Y,A.a5,12,12)},
$S:107}
C.cv5.prototype={
$0(){return this.a.atx(this.b)},
$S:0}
C.cv4.prototype={
$0(){return this.a.bme(this.b)},
$S:0}
C.cuW.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcF(v).at
x.toString
v=A.f.gcF(v).Q
v.toString
w.jF(A.j.bk(x-200,0,v),A.ev,A.eK)}},
$S:0}
C.cuX.prototype={
$1(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=p.a,m=n.w===d,l=B.n(20)
if(m)x=A.bz
else x=p.b?p.c:A.i
w=B.n(20)
if(m)v=A.fj
else v=p.b?A.bb:A.eH
v=B.ah(v,A.A,m?1.5:1)
u=m?B.a([new B.aZ(0,A.a4,B.r(A.j.S(76.5),A.fj.j()>>>16&255,A.fj.j()>>>8&255,A.fj.j()&255),A.cF,8)],y.V):o
t=B.e(C.ddN(d),o,o,o,o,o,A.la,o,o,o)
s=C.Sc(d)
r=m?A.B:A.a8
if(m)q=A.i
else q=p.b?A.i:A.dg
r=B.e(s,o,o,o,o,o,B.l(o,o,q,o,o,o,o,o,o,o,o,12,o,o,r,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
q=C.zk(d)
if(m)s=B.r(217,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255)
else s=p.b?A.c9:A.di
return new B.ad(A.lQ,B.f_(!1,A.at,!0,o,B.bW(!1,l,!0,B.hY(B.E(B.a([t,A.ad,r,A.au,B.e("("+q+")",o,o,o,o,o,B.l(o,o,s,o,o,o,o,o,o,o,o,11,o,o,A.aM,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,A.k,A.J,0,o,o),o,A.b9,new B.D(x,o,v,w,u,o,A.z),A.QA,o,o,o,o,A.n7,o,o,o),o,!0,o,o,o,o,o,o,o,o,o,o,o,new C.cuV(n,d),o,o,o,o,o,o,o),A.t,A.K,0,o,o,o,o,o,A.cE),o)},
$S:z+17}
C.cuV.prototype={
$0(){var x=this.a
x.t(new C.cuU(x,this.b))
x.qL()},
$S:0}
C.cuU.prototype={
$0(){this.a.w=this.b},
$S:0}
C.cuY.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcF(v).at
x.toString
v=A.f.gcF(v).Q
v.toString
w.jF(A.j.bk(x+200,0,v),A.ev,A.eK)}},
$S:0}
C.cuS.prototype={
$0(){var x=this.a
if(x.y)x.t(new C.cuR(x))},
$S:0}
C.cuR.prototype={
$0(){return this.a.y=!1},
$S:0}
C.cuT.prototype={
$0(){var x=this.a
if(!x.y)x.t(new C.cuQ(x))},
$S:0}
C.cuQ.prototype={
$0(){return this.a.y=!0},
$S:0}
C.cvA.prototype={
$0(){if(!this.b){var x=this.a
x.t(new C.cvz(x,this.c))
x.qL()}},
$S:0}
C.cvz.prototype={
$0(){return this.a.x=this.b},
$S:0}
C.cuP.prototype={
$1(d){return J.eN(d)},
$S:z+5}
C.cv8.prototype={
$2(d,e){return d.a},
$S:z+18}
C.cv9.prototype={
$2(d,e){return d.b},
$S:z+19}
C.cv1.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.cv2.prototype={
$2(d,e){var x=d.b
x.toString
return x},
$S:z+7}
C.cv3.prototype={
$2(d,e){var x=d.c
x.toString
return x},
$S:z+7}
C.cD3.prototype={
$1(d){var x=this
switch(d){case"All":return"All ("+J.as(x.b.a.c)+")"
case"ANNAM":return"ANNAM ("+x.a.c+")"
case"Partnership":return"Partnership ("+x.a.b+")"
case"Testing":return"Testing ("+x.a.a+")"
default:return d}},
$S:7}
C.cD4.prototype={
$2(d,e){var x
if(e==="All")return!0
if(e==="Testing")return B.n0(d.c)
if(e==="ANNAM"){x=d.c
return B.ph(x)&&!B.n0(x)}if(e==="Partnership"){x=d.c
return!B.ph(x)&&!B.n0(x)}return!0},
$S:z+20}
C.cCZ.prototype={
$1(d){var x=this.a,w=this.b.$2(d,x.e),v=x.d.toLowerCase(),u=v.length===0||A.d.m(d.d.toLowerCase(),v)||A.d.m(d.c.toLowerCase(),v)||A.d.m(d.r.toLowerCase(),v)||A.d.m(d.w.toLowerCase(),v)
return w&&u},
$S:z+0}
C.cD_.prototype={
$0(){B.aF(this.a,!1).aR(null)
return null},
$S:0}
C.cD0.prototype={
$1(d){var x=this.a
x.t(new C.cCY(x,d))},
$S:6}
C.cCY.prototype={
$0(){return this.a.d=this.b},
$S:0}
C.cD1.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.a,o=p.e===d,n=B.n(24)
if(o)x=r.b?D.arH:A.dg
else x=A.K
w=B.n(24)
if(o)v=A.K
else v=r.b?B.r(89,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.dG
v=B.ah(v,A.A,1)
u=y.p
t=B.a([],u)
if(o)A.f.B(t,B.a([E.GG,A.ad],u))
u=r.c.$1(d)
if(o)s=A.i
else s=r.b?A.i:A.ch
t.push(B.e(u,q,q,q,q,q,B.l(q,q,s,q,q,q,q,q,q,q,q,13,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q))
return new B.ad(D.ayK,B.f_(!1,A.at,!0,q,B.bW(!1,n,!0,B.hY(B.E(t,A.r,A.k,A.J,0,q,q),q,A.b9,new B.D(x,q,v,w,q,q,A.z),D.Ey,q,q,q,q,A.wz,q,q,q),q,!0,q,q,q,q,q,q,q,q,q,q,q,new C.cCX(p,d),q,q,q,q,q,q,q),A.t,A.K,0,q,q,q,q,q,A.cE),q)},
$S:151}
C.cCX.prototype={
$0(){var x=this.a
x.t(new C.cCV(x,this.b))},
$S:0}
C.cCV.prototype={
$0(){return this.a.e=this.b},
$S:0}
C.cD2.prototype={
$2(d,e){var x,w,v,u,t,s=this,r=null,q=s.b[e],p=s.a,o=p.a,n=o.d
n=n==null?r:n.c
x=n===q.c
n=B.n(10)
o=o.r
o=B.r(31,o.j()>>>16&255,o.j()>>>8&255,o.j()&255)
w=q.x
v=w?B.r(38,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):B.r(38,A.bk.j()>>>16&255,A.bk.j()>>>8&255,A.bk.j()&255)
v=B.B(r,B.ai(A.jY,w?A.cX:A.bk,r,r,20),A.t,r,r,new B.D(v,r,r,r,r,r,A.aV),r,36,r,r,r,r,r,36)
u=B.e(q.d,r,r,r,r,r,B.l(r,r,s.c,r,r,r,r,r,r,r,r,14,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=q.f
w=w.length!==0?w:"Weather Node"
t=q.r
t=t.length!==0?t:q.w
t=B.e(w+"  \u2022  "+t,r,r,r,r,r,B.l(r,r,s.d,r,r,r,r,r,r,r,r,12,r,r,r,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=x?B.ai(A.j9,p.a.r,r,r,20):r
return B.eZ(!1,r,r,r,!0,r,r,r,!0,r,v,r,r,r,r,new C.cCW(p,q),x,r,o,new B.aO(n,A.G),r,r,t,r,u,r,w,r)},
$S:60}
C.cCW.prototype={
$0(){return this.a.a.bG3(0,this.b)},
$S:0};(function installTearOffs(){var x=a._instance_2u,w=a._instance_0u
var v
x(v=C.agU.prototype,"gaZN","aZO",11)
w(v,"gbfG","EJ",4)
w(v,"gbgN","qL",4)
w(v,"gbqc","bqd",12)
w(v,"gbgM","UV",4)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.k,[C.kV,C.m7,C.ri,C.b50])
w(C.og,B.Eb)
x(B.m6,[C.bBD,C.bBC,C.bBy,C.bBz,C.bBh,C.bBj,C.bBi,C.bBg,C.bBk,C.bBl,C.bBm,C.bBq,C.bBt,C.bBu,C.bBw,C.bBx,C.bBo,C.bBG,C.bBH,C.cvC,C.cvi,C.cvn,C.cvp,C.cvq,C.cvr,C.cvs,C.cvt,C.cvc,C.cvd,C.cvy,C.cvx,C.cvu,C.cuE,C.cuG,C.cuI,C.cuK,C.cuM,C.cuN,C.cva,C.cuX,C.cuP,C.cv1,C.cD3,C.cCZ,C.cD0,C.cD1])
x(B.tP,[C.bBE,C.bBA,C.bBr,C.bBs,C.bBv,C.bBn,C.bBp,C.cv7,C.cv8,C.cv9,C.cv2,C.cv3,C.cD4,C.cD2])
x(B.al,[C.GU,C.Q3])
x(B.ao,[C.agU,C.aUh])
x(B.rw,[C.cvg,C.cvh,C.cvm,C.cvo,C.cvj,C.cvk,C.cvl,C.cvb,C.cve,C.cvf,C.cvD,C.cvv,C.cvw,C.cvB,C.cuF,C.cuH,C.cuJ,C.cuL,C.cuO,C.cuZ,C.cv_,C.cv0,C.cv6,C.cv5,C.cv4,C.cuW,C.cuV,C.cuU,C.cuY,C.cuS,C.cuR,C.cuT,C.cuQ,C.cvA,C.cvz,C.cD_,C.cCY,C.cCX,C.cCV,C.cCW])})()
B.wW(b.typeUniverse,JSON.parse('{"og":{"M":[]},"Q3":{"al":[],"m":[]},"GU":{"al":[],"m":[]},"agU":{"ao":["GU"]},"aUh":{"ao":["Q3"]}}'))
var y=(function rtii(){var x=B.am
return{F:x("ri"),e:x("m7"),k:x("aj"),A:x("I<ri>"),V:x("I<aZ>"),D:x("I<jz<@,@>>"),o:x("I<m7>"),G:x("I<Q<m7>>"),K:x("I<P<aj,a9>>"),t:x("I<P<c,@>>"),B:x("I<kV>"),s:x("I<c>"),p:x("I<m>"),n:x("I<a9>"),Y:x("Q<m7>"),E:x("Q<P<c,@>>"),T:x("Q<kV>"),j:x("Q<@>"),P:x("P<c,@>"),M:x("H<og,ad>"),b:x("H<c,ad>"),X:x("H<c,an<hT>>"),w:x("kn"),z:x("ny"),q:x("hT"),m:x("kV"),N:x("c"),C:x("wq"),U:x("e1<a9>"),l:x("m"),i:x("a9"),I:x("@"),r:x("d0"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.ajd=new B.F3(null,null)
D.alu=new B.aA(0,280,0,1/0)
D.MT=new B.aA(26,1/0,36,1/0)
D.NP=new B.jg(null,null,null,null,null,A.fj,null,null,null,null)
D.can=new B.R("Aligning telemetry streams...",null,M.Kl,null,null,null,null,null,null,null,null)
D.bGL=x([D.NP,A.ae,D.can],y.p)
D.avN=new B.iF(A.ag,A.k,A.J,A.r,null,A.y,null,0,D.bGL,null)
D.aq_=new B.eX(A.a9,null,null,D.avN,null)
D.c8B=new B.R("No historical telemetry points found for this range.",null,E.Kq,null,null,null,null,null,null,null,null)
D.aq2=new B.eX(A.a9,null,null,D.c8B,null)
D.arq=new B.z(1,0.9568627450980393,0.9686274509803922,0.984313725490196,A.x)
D.arA=new B.z(1,0.11764705882352941,0.22745098039215686,0.37254901960784315,A.x)
D.arE=new B.z(1,0.11764705882352941,0.1803921568627451,0.23921568627450981,A.x)
D.arH=new B.z(1,0.3333333333333333,0.37254901960784315,0.42745098039215684,A.x)
D.ats=new B.z(1,0.054901960784313725,0.10196078431372549,0.1411764705882353,A.x)
D.oB=new C.og(0,"temperature")
D.rB=new C.og(1,"humidity")
D.PD=new C.og(2,"pressure")
D.axx=new B.i1(10,0.8,null,null,null,A.cA,null)
D.axz=new B.i1(10,1,null,null,null,A.cS,null)
D.Ey=new B.c3(16e4)
D.ayK=new B.ac(0,0,10,0)
D.aH5=new B.a_(57699,"MaterialIcons",!1)
D.aL4=new B.a4(A.dU,14,A.al,null,null,null)
D.aL6=new B.a4(F.Gx,16,null,null,null,null)
D.aOm=new B.a4(A.t_,20,null,null,null,null)
D.aPF=new B.a4(E.Sl,16,null,null,null,null)
D.aPN=new B.a4(K.Gp,54,A.bR,null,null,null)
D.aPT=new B.a4(A.G_,20,null,null,null,null)
D.bBR=x(["https://d1b09mxwt0ho4j.cloudfront.net/default/WS_Device_Activity","https://whnmva5pb4.execute-api.us-east-1.amazonaws.com/default/WS_Latest_Api"],y.s)
D.pq=x([A.fj,A.cX,A.D8,A.Dm,A.Px,A.lz,E.Db,A.r4],B.am("I<z>"))
D.bE4=x([],y.o)
D.amq=new B.aZ(0,A.a4,A.dG,A.hk,8)
D.bFi=x([D.amq],y.V)
D.avQ=new C.og(3,"windSpeed")
D.avR=new C.og(4,"rainfall")
D.avS=new C.og(5,"solar")
D.avT=new C.og(6,"heatIndex")
D.avU=new C.og(7,"dewPoint")
D.avV=new C.og(8,"deltaT")
D.avW=new C.og(9,"battery")
D.bFG=x([D.oB,D.rB,D.PD,D.avQ,D.avR,D.avS,D.avT,D.avU,D.avV,D.avW],B.am("I<og>"))
D.bL2=new B.zZ(!1,7,7,null,A.iw,A.i,1,null)
D.bL3=new B.zZ(!1,4,4,null,A.iw,null,2,null)
D.c1g=new B.K(!0,A.dg,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c1P=new B.K(!0,A.dS,null,null,null,null,11.5,A.a8,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.au3=new B.z(1,0.7058823529411765,0.3254901960784314,0.03529411764705882,A.x)
D.c2M=new B.K(!0,D.au3,null,null,null,null,11.5,A.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c8F=new B.R("Add Device",null,A.dB,null,null,null,null,null,null,null,null)
D.c9u=new B.R("Swap 1 & 2",null,A.ld,null,null,null,null,null,null,null,null)})();(function staticFields(){$.d24=B.a([],y.s)})()};
(a=>{a["SqBKZR9HPZULWVuhRA7Rv7eLkDU="]=a.current})($__dart_deferred_initializers__);