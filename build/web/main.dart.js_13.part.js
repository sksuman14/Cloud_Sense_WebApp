((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,B,A,G,C={
Sf(d){switch(d.a){case 0:return"Temperature"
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
deO(d){switch(d.a){case 0:return"\ud83c\udf21\ufe0f"
case 1:return"\ud83d\udca7"
case 2:return"\u23f1\ufe0f"
case 3:return"\ud83d\udca8"
case 4:return"\ud83c\udf27\ufe0f"
case 5:return"\u2600\ufe0f"
case 6:return"\ud83d\udd25"
case 7:return"\u2744\ufe0f"
case 8:return"\ud83c\udfaf"
case 9:return"\ud83d\udd0b"}},
bC3(){var x=0,w=B.w(y.T),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,b0,b1,b2,b3,b4,b5,b6,b7,b8,b9
var $async$bC3=B.x(function(c1,c2){if(c1===1){t.push(c2)
x=u}for(;;)switch(x){case 0:u=4
x=7
return B.e(B.dW(new B.H(D.bCf,new C.bC5(),y.X),!1,y.q),$async$bC3)
case 7:s=c2
r=B.a([],y.t)
for(a8=J.aq(s),a9=y.P;a8.q();){q=a8.gD(a8)
if(q.b===200)try{b0=q
p=A.a0.al(0,B.bC(B.bB(b0.e)).al(0,b0.w))
o=J.h(p,"devices")
if(o!=null&&J.cu(o))J.mN(r,J.ht(o,a9))}catch(c0){}}n=B.J(y.N,y.m)
m=new B.aj(Date.now(),0,!1)
for(a8=r,a9=a8.length,b2=0;b2<a8.length;a8.length===a9||(0,B.T)(a8),++b2){l=a8[b2]
b0=J.h(l,"deviceid#topic")
b3=b0==null?null:J.n(b0)
k=b3==null?"":b3
b0=J.h(l,"DeviceId")
if(b0==null)b0=J.h(l,"Device_ID")
if(b0==null)b0=J.h(l,"ANNAM_ID")
if(b0==null){b0=k
b4=J.Z(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.id(k,"#")[0]:k}j=J.n(b0)
i=B.cPB(l)
if(J.as(i)===0)continue
h=i.toUpperCase()
if(J.j(h,"TS018")||J.j(h,"ANNAM001"))continue
g=B.ey(i)
b0=J.h(l,"Topic")
if(b0==null)b0=J.h(l,"topic")
if(b0==null){b0=k
b4=J.Z(b0)
b5=b4.gE(b0)
if(0>b5)B.ak(B.ei(0,0,b4.gE(b0),null,null))
b0=B.bf(b0,"#",0)?J.id(k,"#")[1]:""}f=A.d.F(J.n(b0))
e=B.pk(f)
d=J.as(f)!==0&&!J.j(f,"Unknown")?f:A.f.ga8(B.on(i).split("#"))
a0=null
b0=J.h(l,"TimeStamp_IST")
if(b0==null)b0=J.h(l,"TimeStamp")
if(b0==null)b0=J.h(l,"Time_Stamp")
b6=b0==null?J.h(l,"human_time"):b0
a1=b6==null?J.h(l,"timestamp"):b6
if(a1!=null){a0=B.jF(J.n(a1))
if(a0==null)try{a0=B.ba("yyyy-MM-dd HH:mm:ss",null).h4(J.n(a1),!1,!1)}catch(c0){}}if(a0!=null){b0=m
b4=a0
b5=b0.a
b7=b4.a
b8=A.v.bA(b0.b-b4.b+1000*(b5-b7),36e8)<=2}else b8=!1
a2=b8
a3=B.bgV(l)
b0=J.h(l,"State")
if(b0==null)b0=J.h(l,"state")
a4=J.n(b0==null?"":b0)
if(J.as(k)===0){B.f(i)
B.f(d)}b0=J.as(g)!==0?g:i
b4=e.a
b5=J.as(a3)!==0?a3:"India"
b7=J.as(a4)!==0?a4:"Punjab / Kerala"
a5=new C.kW(i,b0,b4,b5,b7,a2,l)
J.cB(n,i,a5)}a8=n
a9=B.y(a8).i("bq<2>")
o=B.N(new B.bq(a8,a9),a9.i("F.E"))
a6=o
J.JF(a6,new C.bC6())
v=a6
x=1
break
u=2
x=6
break
case 4:u=3
b9=t.pop()
a7=B.V(b9)
B.d_().$1("Error in fetchAllStations: "+B.f(a7))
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
return B.v($async$bC3,w)},
bC7(d,e){return C.dnZ(d,e)},
dnZ(b0,b1){var x=0,w=B.w(y.E),v,u=2,t=[],s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6,a7,a8,a9
var $async$bC7=B.x(function(b2,b3){if(b2===1){t.push(b3)
x=u}for(;;)switch(x){case 0:a8=B.b9k(b1)
if(a8==null){v=B.a([],y.t)
x=1
break}l=new B.aj(Date.now(),0,!1)
switch(b0){case"7days":k=B.b3(B.aJ(l),B.aR(l),B.b6(l),0,0,0,0,0).ci(-864e8)
j=k.ci(-5184e8)
break
case"30days":j=l.ci(-2592e9)
k=l
break
case"1day":default:k=l
j=k
break}i=B.ba("dd-MM-yyyy",null)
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
d=B.c9(B.aN(b1,e,""),null)
if(d==null)d=1
if(A.d.u(b1,"AWS_"))a0=A.d.bf(b1,4)
else{e=B.ax("^[A-Za-z]{2}",!0,!1,!1)
a0=e.b.test(b1)?A.d.bf(b1,2):b1}e=B.ax("^\\d+$",!0,!1,!1)
if(e.b.test(a0))a0=A.v.k(B.bZ(a0,null,null))
if(A.d.u(b1.toUpperCase(),"AT"))a0="AWS_Testing_"+d
else if(A.d.u(b1,"KR")||A.d.u(b1,"PJ")||A.d.m(b1,"Punjab")||A.d.m(b1,"ANNAM-PB")||A.d.m(b1,"ANNAM-KL"))a0=A.v.k(d)
else if(A.d.u(b1.toUpperCase(),"SH")||A.d.u(b1.toUpperCase(),"SOBHA"))a0=A.v.k(d!==0?d:1)
a1=A.d.aN(A.v.k(d),3,"0")
a2=A.d.aN(A.v.k(d),2,"0")
e=B.ba("MMM",null).b1(k)
a3=B.ba("yyyy-MM-dd",null).b1(j)
a4=B.ba("yyyy-MM-dd",null).b1(k)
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
r=J.h4(s,"?")?"&":"?"
q=B.f(s)+B.f(r)+"t="+Date.now()
x=7
return B.e(B.d9(B.bg(q,0,null),null).de(0,A.kK),$async$bC7)
case 7:p=b3
if(p.b===200){e=p
o=A.a0.al(0,B.bC(B.bB(e.e)).al(0,e.w))
if(y.j.b(o)){e=J.ht(o,y.P)
v=e
x=1
break}else{e=y.P
if(e.b(o)){a5=J.h(o,"items")
a6=a5==null?J.h(o,"sensor_data_items"):a5
n=a6==null?J.h(o,"weather_items"):a6
if(n!=null){e=J.ht(n,e)
v=e
x=1
break}}}}u=2
x=6
break
case 4:u=3
a9=t.pop()
m=B.V(a9)
B.d_().$1("Error fetching station history for "+b1+": "+B.f(m))
x=6
break
case 3:x=2
break
case 6:v=B.a([],y.t)
x=1
break
case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$bC7,w)},
do0(d){var x,w,v,u,t,s,r,q=null
if(d==null)return q
x=A.d.F(J.n(d))
if(J.as(x)===0)return q
v=B.c9(x,q)
if(v!=null&&J.as(x)>=10){if(J.as(x)===10)return new B.aj(B.ea(v*1000,0,!1),0,!1)
return new B.aj(B.ea(v,0,!1),0,!1)}u=["yyyy-MM-dd HH:mm:ss","dd-MM-yyyy HH:mm:ss","dd/MM/yyyy HH:mm:ss","yyyy-MM-ddTHH:mm:ss","yyyy-MM-dd hh:mm a","yyyy/MM/dd,HH:mm:ss","yyyy-MM-dd","dd-MM-yyyy"]
for(t=0;t<8;++t){w=u[t]
try{s=B.ba(w,q).h4(x,!1,!1)
return s}catch(r){}}return B.jF(x)},
O7(d,e){var x,w,v,u,t,s,r=new C.bC0(),q=new C.bC1(d,r)
switch(e.a){case 0:return q.$1(B.a(["CurrentTemperature","current_temperature","Temperature","temperature","NowTemperature","now_temperature","temp","temp_c","AverageTemperature","DailyMaximumTemperature","MaximumTemperature","CorrectedTemp","CorrectedTemperature"],y.s))
case 1:return q.$1(B.a(["CurrentHumidity","current_humidity","Humidity","humidity","NowRelativeHumidity","now_relative_humidity","now_humidity","AverageHumidity","MaximumRelativeHumidity","CorrectedHumidity"],y.s))
case 2:return q.$1(B.a(["now_pressure","NowPressure","AtmPressure","CurrentPressure","pressure","Pressure","Average_Pressure","Maximum_Pressure"],y.s))
case 3:return q.$1(B.a(["NowWindSpeed","now_wind_speed","CurrentWindSpeed","WindSpeed","wind_speed","AverageWindSpeed","max_wind_gust"],y.s))
case 4:return q.$1(B.a(["Rainfall","rainfall","RainfallHourly","RainfallDaily","RainfallCumulative","RainLevel","RainfallHourlyComulative","RainfallDailyComulative"],y.s))
case 5:return q.$1(B.a(["now_light","Solar_Radiation","SolarRadiation","Radiation","LightIntensity","solar_radiation","PAR","lux"],y.s))
case 9:return q.$1(B.a(["BatteryVoltage","battery_voltage","voltage","Battery","PanelVoltage"],y.s))
case 7:q=J.Z(d)
x=q.h(d,"DewPoint")
w=r.$1(x==null?q.h(d,"dew_point"):x)
if(w!=null)return w
v=C.O7(d,D.oG)
u=C.O7(d,D.rH)
if(v!=null&&u!=null&&u>0){t=17.27*v/(237.7+v)+Math.log(u/100)
return 237.7*t/(17.27-t)}return null
case 6:q=J.Z(d)
x=q.h(d,"HeatIndex")
if(x==null)x=q.h(d,"Heat_Index_Feels_Like")
w=r.$1(x==null?q.h(d,"feels_like"):x)
if(w!=null)return w
v=C.O7(d,D.oG)
u=C.O7(d,D.rH)
if(v!=null&&u!=null){if(v<27)return v
s=v*9/5+32
return(-42.379+2.04901523*s+10.14333127*u-0.22475541*s*u-0.00683783*s*s-0.05481717*u*u+0.00122874*s*s*u+0.00085282*s*u*u-0.00000199*s*s*u*u-32)*5/9}return null
case 8:q=J.Z(d)
x=q.h(d,"DeltaT")
w=r.$1(x==null?q.h(d,"delta_t"):x)
if(w!=null)return w
v=C.O7(d,D.oG)
u=C.O7(d,D.rH)
if(v!=null&&u!=null)return v-(v*Math.atan(0.151977*Math.sqrt(u+8.313659))+Math.atan(v+u)-Math.atan(u-1.676331)+0.00391838*Math.pow(u,1.5)*Math.atan(0.023101*u)-4.686035)
return null}},
dnY(d,e){var x,w,v,u,t,s,r,q,p,o,n=B.a([],y.o)
for(x=J.aq(d),w=e===D.PM,v=e===D.oG,u=e===D.rH;x.q();){t=x.gD(x)
s=J.Z(t)
r=s.h(t,"TimeStamp_IST")
if(r==null)r=s.h(t,"TimeStamp")
if(r==null)r=s.h(t,"Time_Stamp")
if(r==null)r=s.h(t,"human_time")
if(r==null)r=s.h(t,"HumanTime")
q=r==null?s.h(t,"timestamp"):r
p=C.do0(q==null?s.h(t,"EpochTime"):q)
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
n.push(new C.m7(p,o))}}A.f.cL(n,new C.bC2())
return n},
dnW(d,e){var x,w,v,u,t,s,r,q,p,o,n,m
if(e.length===0||A.f.e_(e,new C.bBK()))return B.a([],y.A)
x=new C.bBM(d)
w=B.a([],y.K)
v=y.k
u=B.b9(v)
for(t=e.length,s=y.i,r=0;r<e.length;e.length===t||(0,B.T)(e),++r){q=B.J(v,s)
for(p=J.aq(e[r]);p.q();){o=p.gD(p)
n=x.$1(o.a)
q.n(0,n,o.b)
u.C(0,n)}w.push(q)}m=B.N(u,u.$ti.i("ck.E"))
A.f.fT(m)
v=B.P(m).i("H<1,rj>")
v=B.N(new B.H(m,new C.bBL(w),v),v.i("aw.E"))
return v},
dnX(a2,a3,a4,a5){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d=null,a0=B.P(a2),a1=a0.i("a6<1>")
a0=a0.i("d0<1,a9>")
x=a0.i("F.E")
w=B.N(new B.d0(new B.a6(a2,new C.bBN(),a1),new C.bBO(),a0),x)
v=B.N(new B.d0(new B.a6(a2,new C.bBP(),a1),new C.bBT(),a0),x)
if(w.length!==0)A.f.cS(w,A.qP)
if(w.length!==0)A.f.cS(w,A.ls)
u=w.length!==0?A.f.cS(w,new C.bBU())/w.length:d
if(v.length!==0)A.f.cS(v,A.qP)
if(v.length!==0)A.f.cS(v,A.ls)
t=v.length!==0?A.f.cS(v,new C.bBV())/v.length:d
s=B.N(new B.a6(a2,new C.bBW(),a1),a1.i("F.E"))
r=d
if(s.length!==0){a0=B.P(s).i("H<1,a9>")
q=B.N(new B.H(s,new C.bBX(),a0),a0.i("aw.E"))
p=A.f.cS(q,new C.bBY())/q.length
new B.H(q,new C.bBZ(),B.P(q).i("H<1,a9>")).cS(0,A.ls)
o=s.length
if(o>=3){n=new B.H(s,new C.bC_(),a0).cS(0,new C.bBQ())/o
m=new B.H(s,new C.bBR(),a0).cS(0,new C.bBS())/o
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
C.Sf(a5)}return new C.b5o()},
do_(d,e,f){var x,w,v,u,t,s,r,q,p=B.ba("yyyy-MM-dd HH:mm:ss",null),o=y.s,n=B.a(["Timestamp"],o)
A.f.B(n,new B.H(d,new C.bC8(e),B.P(d).i("H<1,c>")))
n.push("Spread ("+C.zm(e)+")")
n=A.f.aR(n,",")+"\n"
for(x=f.length,w=y.N,v=0;v<f.length;f.length===x||(0,B.T)(f),++v,n=r){u=f[v]
t=p.b1(u.a)
s=B.oB(d.length,new C.bC9(u),!0,w)
r=u.gaOc()
q=r==null?null:A.j.P(r,2)
if(q==null)q=""
r=B.a([t],o)
A.f.B(r,s)
r.push(q)
r=n+(A.f.aR(r,",")+"\n")}return n.charCodeAt(0)==0?n:n},
kW:function kW(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.f=f
_.r=g
_.w=h
_.x=i
_.y=j},
m7:function m7(d,e){this.a=d
this.b=e},
rj:function rj(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.e=g},
b5o:function b5o(){},
oi:function oi(d,e){this.a=d
this.b=e},
bC5:function bC5(){},
bC4:function bC4(d){this.a=d},
bC6:function bC6(){},
bC0:function bC0(){},
bC1:function bC1(d,e){this.a=d
this.b=e},
bC2:function bC2(){},
bBK:function bBK(){},
bBM:function bBM(d){this.a=d},
bBL:function bBL(d){this.a=d},
bBJ:function bBJ(d){this.a=d},
bBN:function bBN(){},
bBO:function bBO(){},
bBP:function bBP(){},
bBT:function bBT(){},
bBU:function bBU(){},
bBV:function bBV(){},
bBW:function bBW(){},
bBX:function bBX(){},
bBY:function bBY(){},
bBZ:function bBZ(){},
bC_:function bC_(){},
bBQ:function bBQ(){},
bBR:function bBR(){},
bBS:function bBS(){},
bC8:function bC8(d){this.a=d},
bC9:function bC9(d){this.a=d},
dkh(d,e){return new C.GX(d,e,null)},
GX:function GX(d,e,f){this.c=d
this.d=e
this.a=f},
ah8:function ah8(d,e,f,g,h,i){var _=this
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
cwA:function cwA(){},
cwe:function cwe(d){this.a=d},
cwf:function cwf(d){this.a=d},
cwg:function cwg(d){this.a=d},
cwk:function cwk(d){this.a=d},
cwl:function cwl(d){this.a=d},
cwm:function cwm(d){this.a=d},
cwn:function cwn(d){this.a=d},
cwo:function cwo(d){this.a=d},
cwp:function cwp(){},
cwq:function cwq(){},
cwr:function cwr(d){this.a=d},
cwh:function cwh(d){this.a=d},
cwi:function cwi(d,e,f){this.a=d
this.b=e
this.c=f},
cwj:function cwj(d,e){this.a=d
this.b=e},
cw9:function cw9(d){this.a=d},
cwa:function cwa(d){this.a=d},
cwb:function cwb(d){this.a=d},
cwc:function cwc(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cwd:function cwd(d,e){this.a=d
this.b=e},
cwB:function cwB(d){this.a=d},
cww:function cww(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cwv:function cwv(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cws:function cws(d){this.a=d},
cwt:function cwt(d,e){this.a=d
this.b=e},
cwu:function cwu(d,e,f){this.a=d
this.b=e
this.c=f},
cwz:function cwz(d,e){this.a=d
this.b=e},
cvC:function cvC(){},
cvD:function cvD(d){this.a=d},
cvE:function cvE(){},
cvF:function cvF(d){this.a=d},
cvG:function cvG(){},
cvH:function cvH(d){this.a=d},
cvI:function cvI(){},
cvJ:function cvJ(d){this.a=d},
cvK:function cvK(){},
cvL:function cvL(){},
cvM:function cvM(d,e){this.a=d
this.b=e},
cw8:function cw8(){},
cvX:function cvX(d){this.a=d},
cvY:function cvY(d){this.a=d},
cvZ:function cvZ(d){this.a=d},
cw4:function cw4(d){this.a=d},
cw5:function cw5(d,e,f,g,h,i,j){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j},
cw3:function cw3(d,e){this.a=d
this.b=e},
cw2:function cw2(d,e){this.a=d
this.b=e},
cvU:function cvU(d){this.a=d},
cvV:function cvV(d,e,f){this.a=d
this.b=e
this.c=f},
cvT:function cvT(d,e){this.a=d
this.b=e},
cvS:function cvS(d,e){this.a=d
this.b=e},
cvW:function cvW(d){this.a=d},
cvQ:function cvQ(d){this.a=d},
cvP:function cvP(d){this.a=d},
cvR:function cvR(d){this.a=d},
cvO:function cvO(d){this.a=d},
cwy:function cwy(d,e,f){this.a=d
this.b=e
this.c=f},
cwx:function cwx(d,e){this.a=d
this.b=e},
cvN:function cvN(){},
cw6:function cw6(){},
cw7:function cw7(){},
cw_:function cw_(){},
cw0:function cw0(){},
cw1:function cw1(){},
Q5:function Q5(d,e,f,g,h,i,j){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.r=h
_.w=i
_.a=j},
aUB:function aUB(){var _=this
_.d=""
_.e="All"
_.c=_.a=null},
cE1:function cE1(d,e){this.a=d
this.b=e},
cE2:function cE2(){},
cDX:function cDX(d,e){this.a=d
this.b=e},
cDY:function cDY(d){this.a=d},
cDZ:function cDZ(d){this.a=d},
cDW:function cDW(d,e){this.a=d
this.b=e},
cE_:function cE_(d,e,f){this.a=d
this.b=e
this.c=f},
cDV:function cDV(d,e){this.a=d
this.b=e},
cDT:function cDT(d,e){this.a=d
this.b=e},
cE0:function cE0(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cDU:function cDU(d,e){this.a=d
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
C.kW.prototype={}
C.m7.prototype={}
C.rj.prototype={
gaOc(){var x=y.U,w=B.N(new B.dT(this.e,x),x.i("F.E"))
if(w.length<2)return null
return A.f.cS(w,A.ls)-A.f.cS(w,A.qP)}}
C.b5o.prototype={}
C.oi.prototype={
I(){return"ComparisonParam."+this.b}}
C.GX.prototype={
aa(){var x=y.B
return new C.ah8(B.a([],x),B.a([],x),D.oG,B.a([],y.G),B.a([],y.A),B.mw(0,null,null))}}
C.ah8.prototype={
gaxA(){var x=this.r
return x.length>1?x[1]:null},
p(){this.ay.p()
this.aF()},
aB(){var x=this
x.aL()
x.ch=B.Iq(A.ds,x.gb_k(),!0,A.c7,A.lh,1.5,null,A.hS,A.iK)
x.CW=B.Yz(!0,!1,!0,!0,!1,A.hT)
x.EP()},
b_l(a1,a2){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e=this,d=null,a0=a2.e
if(a0==null||a0.a.length===0)return A.bf
x=a0.a
w=A.f.gS(x).a
if(w instanceof B.aj)v=w
else v=typeof w=="number"?new B.aj(B.ea(A.j.bd(w),0,!1),0,!1):d
if(v!=null)u=e.x===1?B.ba("HH:mm",d).b1(v):B.ba("dd MMM HH:mm",d).b1(v)
else{t=w==null?d:J.n(w)
u=t==null?"":t}s=B.a([],y.n)
t=y.p
r=B.a([],t)
for(q=a0.c,p=0;p<x.length;++p){o=x[p].b
n=p<q.length?q[p]:p
m=e.r
l=n<m.length?m[n].d:"Device "+(n+1)
k=D.pt[A.v.aK(n,8)]
m=o!=null
if(m)s.push(o)
j=B.B(d,d,A.t,d,d,new B.D(k,d,d,d,d,d,A.aU),d,8,d,d,d,d,d,8)
i=B.d(l+": ",d,d,d,d,d,D.c1O,d,d,d)
r.push(new B.ad(A.oU,B.E(B.a([j,A.ad,i,B.d(m?A.j.P(o,2)+" "+C.zm(e.w):"--",d,d,d,d,d,E.nW,d,d,d)],t),A.r,A.k,A.J,0,d,d),d))}if(e.r.length===2&&s.length===2){h=s[0]-s[1]
x=h>0?"+":""
g=x+A.j.P(h,2)+" "+C.zm(e.w)
f="Diff (\u0394): "}else{g=d
f=g}x=B.o(8)
q=B.a([B.d(u,d,d,d,d,d,E.aeE,A.b6,d,d),D.axS],t)
A.f.B(q,r)
if(f!=null&&g!=null)A.f.B(q,B.a([D.axQ,B.E(B.a([B.d(f,d,d,d,d,d,D.c2m,d,d,d),B.d(g,d,d,d,d,d,D.c3k,d,d,d)],t),A.r,A.k,A.J,0,d,d)],t))
return B.f2(!1,A.au,!0,d,new B.dr(D.alK,B.cQp(B.B(d,B.L(q,A.br,d,A.k,A.J,0,A.y),A.t,d,d,new B.D(A.aV,d,d,x,D.bFI,d,A.z),d,d,d,d,A.dm,d,d,d),d),d),A.t,A.K,0,d,d,d,d,d,A.cF)},
v7(){var x=0,w=B.w(y.H),v=1,u=[],t=this,s,r,q,p,o,n,m
var $async$v7=B.x(function(d,e){if(d===1){u.push(e)
x=v}for(;;)switch(x){case 0:q=t.r
p=B.P(q).i("H<1,c>")
o=B.N(new B.H(q,new C.cwA(),p),p.i("aw.E"))
n=o
$.d35=n
v=3
x=6
return B.e(B.dX(),$async$v7)
case 6:s=e
x=7
return B.e(s.cH("StringList","comparison_selected_sensors",n),$async$v7)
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
return B.v($async$v7,w)},
EP(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5,a6
var $async$EP=B.x(function(a7,a8){if(a7===1){t.push(a8)
x=u}for(;;)switch(x){case 0:s.t(new C.cwe(s))
u=4
f={}
x=7
return B.e(C.bC3(),$async$EP)
case 7:r=a8
if(s.c==null){x=1
break}if(J.eP(r)){s.t(new C.cwf(s))
x=1
break}e=y.B
f.a=B.a([],e)
d=s.a
a0=d.c==null
x=!a0||d.d!=null?8:10
break
case 8:q=!a0?J.tH(r,new C.cwg(s),new C.cwk(r)):J.f5(r)
if(s.a.d!=null)a1=J.tH(r,new C.cwl(s),new C.cwm(r))
else a1=J.as(r)>1?J.h(r,1):J.f5(r)
p=a1
f.a=B.a([q,p],e)
x=9
break
case 10:o=B.dN($.d35,!0,y.N)
x=J.as(o)===0?11:12
break
case 11:u=14
x=17
return B.e(B.dX(),$async$EP)
case 17:n=a8
a2=n.Qt("comparison_selected_sensors")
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
l=J.eU(r,new C.cwn(m))
if(J.cu(l)&&!A.f.cw(f.a,new C.cwo(m)))f.a.push(J.f5(l))}case 9:if(f.a.length<2){k=J.eU(r,new C.cwp())
j=J.eU(r,new C.cwq())
i=J.cu(k)?J.f5(k):J.f5(r)
if(J.cu(j))p=J.f5(j)
else p=J.as(r)>1?J.h(r,1):J.f5(r)
h=p
if(i.c===h.c&&J.as(r)>1)h=J.tH(r,new C.cwr(i),new C.cwh(r))
f.a=B.a([i,h],e)}s.t(new C.cwi(f,s,r))
s.v7()
s.qM()
u=2
x=6
break
case 4:u=3
a6=t.pop()
g=B.V(a6)
if(s.c!=null)s.t(new C.cwj(s,g))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$EP,w)},
qM(){var x=0,w=B.w(y.H),v,u=2,t=[],s=this,r,q,p,o,n,m,l,k,j,i,h,g
var $async$qM=B.x(function(d,e){if(d===1){t.push(e)
x=u}for(;;)switch(x){case 0:if(s.r.length<2){x=1
break}s.t(new C.cw9(s))
u=4
k=s.x
if(k===7)j="7days"
else j=k===30?"30days":"1day"
r=j
k=s.r
x=7
return B.e(B.dW(new B.H(k,new C.cwa(r),B.P(k).i("H<1,ao<Q<O<c,@>>>>")),!1,y.E),$async$qM)
case 7:q=e
p=J.c3(q,new C.cwb(s),y.Y).aZ(0)
k=s.x
if(k===1)i=30
else i=k===7?60:120
o=i
n=C.dnW(B.cY(0,0,0,0,o,0),p)
k=s.r
m=C.dnX(n,k[0].d,k[1].d,s.w)
if(s.c!=null)s.t(new C.cwc(s,p,n,m))
u=2
x=6
break
case 4:u=3
g=t.pop()
l=B.V(g)
if(s.c!=null)s.t(new C.cwd(s,l))
x=6
break
case 3:x=2
break
case 6:case 1:return B.u(v,w)
case 2:return B.t(t.at(-1),w)}})
return B.v($async$qM,w)},
bqT(){var x=this
if(x.r.length<2)return
x.t(new C.cwB(x))
x.v7()
x.qM()},
atY(d){var x,w,v,u=this,t=u.c
t.toString
t=B.a_(t)
x=d==null
w=x?D.pt[A.v.aK(u.r.length,8)]:D.pt[A.v.aK(d,8)]
v=u.c
v.toString
B.cNF(A.K,new C.cww(u,x,d,t.ax.a===A.a6,w),v,!0,null,!1,y.I)},
bmT(d){var x=this
if(x.r.length<=2)return
x.t(new C.cwz(x,d))
x.v7()
x.qM()},
a4j(d){var x,w,v,u,t,s,r=this,q={}
if(J.eP(r.d))return
q.a=q.b=null
x=null
w=null
switch(d){case"punjab_kerala":x=q.b=J.tH(r.d,new C.cvC(),new C.cvD(r))
w=q.a=J.tH(r.d,new C.cvE(),new C.cvF(r))
break
case"campus_farm":x=q.b=J.tH(r.d,new C.cvG(),new C.cvH(r))
w=q.a=J.tH(r.d,new C.cvI(),new C.cvJ(r))
break
case"same_cluster":v=J.eU(r.d,new C.cvK()).aZ(0)
if(v.length>=2){u=v[0]
q.b=u
t=v[1]
q.a=t
w=t
x=u}else{s=J.eU(r.d,new C.cvL()).aZ(0)
if(s.length>=2){u=s[0]
q.b=u
t=s[1]
q.a=t
w=t
x=u}}break}if(x!=null&&w!=null){r.t(new C.cvM(q,r))
r.v7()
r.qM()}},
Vd(){var x=0,w=B.w(y.H),v,u=this,t,s,r,q,p,o
var $async$Vd=B.x(function(d,e){if(d===1)return B.t(e,w)
for(;;)switch(x){case 0:o=u.r
if(o.length<2||u.at.length===0){o=u.c
o.toString
B.cc(o,!0,"No aligned telemetry points available to export.","Export Notice")
x=1
break}t=B.P(o).i("H<1,c>")
s=B.N(new B.H(o,new C.cw8(),t),t.i("aw.E"))
o=u.at
r=C.do_(s,u.w,o)
o=C.Sf(u.w)
t=B.ax("\\s+",!0,!1,!1)
q=B.aN(o,t,"_")
o=u.r.length
t=""+u.x
p=u.c
p.toString
x=3
return B.e(B.Tu(p,r,"CloudSense_Compare_"+o+"_Devices_"+q+"_"+t+"d.csv","text/csv","CloudSense Multi-Station Weather Comparison ("+t+" Days)"),$async$Vd)
case 3:case 1:return B.u(v,w)}})
return B.v($async$Vd,w)},
J(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=B.dc(d,!0,y.C).a,m=B.aB(d,o,y.w).w.a.a<900,l=n?A.eH:D.arI,k=n?A.ew:A.i,j=n?A.i:A.ch,i=n?A.X:A.bh,h=n?A.b3:A.bF
if(p.e)x=B.bz(B.L(B.a([D.NZ,A.as,B.d("Loading nationwide weather stations...",o,o,o,o,o,B.l(o,o,n?A.X:A.Z,o,o,o,o,o,o,o,o,15,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,o,A.k,A.J,0,A.y),o,o)
else{x=p.f
if(x!=null){w=B.d("Unable to load stations",o,o,o,o,o,B.l(o,o,n?A.i:A.Z,o,o,o,o,o,o,o,o,18,o,o,A.B,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
x=B.a([D.aQa,A.as,w,A.ag,B.d(x,o,o,o,o,o,B.l(o,o,n?A.ca:A.ac,o,o,o,o,o,o,o,o,13,o,o,o,o,o,!0,o,o,o,o,o,o,o,o),A.b6,o,o),A.bH],y.p)
x.push(B.dK(A.GU,E.afb,p.gbgh(),B.ca(o,o,A.fk,o,o,o,o,o,o,A.u,o,o,o,o,o,o,o,o,o,o)))
x=B.bz(new B.ad(A.e5,B.L(x,A.r,o,A.k,A.J,0,A.y),o),o,o)}else{x=p.aZE(n)
w=m?12:32
v=p.aZY(n,m,k,h,j,i)
u=m?12:32
t=p.aZg(n,k)
s=m?12:32
r=p.aYs(n,m,k,h)
q=m?12:32
q=B.btJ(B.cp(B.L(B.a([x,new B.ad(new B.ac(w,12,w,12),v,o),new B.ad(new B.ac(u,6,u,6),t,o),new B.ad(new B.ac(s,8,s,8),r,o),new B.ad(new B.ac(q,12,q,12),p.aYk(n,m,k,h,j),o),A.AI,A.RV],y.p),A.br,o,A.k,A.m,0,A.y),o,A.O,o,A.io,o,A.ah),A.fk,p.gbhq())
x=q}}return B.iK(D.ajs,l,x,o,A.wP,!1,o,o)},
aZE(d){var x=this,w=null,v=d?D.atK:A.bF
return B.B(w,B.cp(B.E(B.a([B.d("QUICK CONTRASTS:",w,w,w,w,w,B.l(w,w,d?A.c7:A.OI,w,w,w,w,w,w,w,w,11,w,w,A.b7,w,w,!0,w,1,w,w,w,w,w,w),w,w,w),A.bZ,x.a90(d,"\ud83c\udf3e Punjab Plains vs Coastal Kerala",new C.cvX(x)),A.a2,x.a90(d,"\ud83c\udfeb Campus Hub vs Agricultural Field",new C.cvY(x)),A.a2,x.a90(d,"\ud83d\udd2c Same Cluster Micro-Deviance",new C.cvZ(x))],y.p),A.r,A.k,A.m,0,w,w),w,A.O,w,w,w,A.Y),A.t,v,w,w,w,w,w,w,A.jU,w,w,w)},
a90(d,e,f){var x=null,w=B.d(e,x,x,x,x,x,x,x,x,x),v=d?D.arW:A.i,u=B.l(x,x,d?A.fW:A.bB,x,x,x,x,x,x,x,x,12,x,x,A.a7,x,x,!0,x,x,x,x,x,x,x,x),t=d?A.b3:A.eI
return B.cWe(v,0,w,u,f,x,new B.aO(B.o(16),A.G),new B.aI(t,1,A.A,-1))},
aZY(d,e,f,g,h,i){var x=this,w=null,v=B.d("Comparing "+x.r.length+" Devices",w,w,w,w,w,B.l(w,w,h,w,w,w,w,w,w,w,w,13,w,w,A.B,w,w,!0,w,w,w,w,w,w,w,w),w,w,w),u=y.p,t=B.a([],u)
if(x.r.length>=2)t.push(B.mC(D.aLs,D.ca7,x.gbqS(),w))
t.push(A.a2)
t.push(B.dK(D.aQ2,D.c9h,new C.cw4(x),B.ca(w,w,A.fk,w,w,w,w,w,w,A.i,w,w,A.dm,w,new B.aO(B.o(8),A.G),w,w,w,w,w)))
return B.L(B.a([B.E(B.a([v,B.E(t,A.r,A.k,A.J,0,w,w)],u),A.r,A.aG,A.m,0,w,w),A.aX,B.dM(new C.cw5(x,e,d,f,g,h,i))],u),A.D,w,A.k,A.m,0,A.y)},
aZg(d,e){var x,w,v=this,u=null,t=d?A.X:A.Z
t=B.bE(t,D.N3,u,D.aQg,u,u,new C.cvU(v),A.aA,u,u,"Slide Left",A.e1)
x=v.c
x.toString
x=B.t7(x).MG(B.eg([A.cq,A.dy,A.dZ],y.z))
w=y.M
w=B.N(new B.H(D.bG5,new C.cvV(v,d,e),w),w.i("aw.E"))
x=B.a8(B.HM(x,B.cp(B.E(w,A.r,A.k,A.m,0,u,u),v.ay,A.O,u,A.mI,u,A.Y)),1,u)
w=d?A.X:A.Z
return B.E(B.a([t,x,B.bE(w,D.N3,u,D.aOJ,u,u,new C.cvW(v),A.aA,u,u,"Slide Right",A.e1)],y.p),A.r,A.k,A.m,0,u,u)},
aYs(d,e,f,g){var x,w,v,u=this,t=null,s=B.o(12),r=B.af(g,A.A,1),q=y.p,p=B.E(B.a([B.d("TIME RANGE:",t,t,t,t,t,B.l(t,t,d?A.c7:A.fl,t,t,t,t,t,t,t,t,11,t,t,A.b7,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),A.aH,u.a97(1,d,"24 Hours"),A.ad,u.a97(7,d,"7 Days"),A.ad,u.a97(30,d,"30 Days")],q),A.r,A.k,A.J,0,t,t),o=B.d("MODE:",t,t,t,t,t,B.l(t,t,d?A.c7:A.fl,t,t,t,t,t,t,t,t,11,t,t,A.b7,t,t,!0,t,0.8,t,t,t,t,t,t),t,t,t),n=B.o(8),m=!u.y?B.r(51,A.fk.j()>>>16&255,A.fk.j()>>>8&255,A.fk.j()&255):A.K,l=B.o(8),k=!u.y
if(k)x=A.fk
else x=d?A.b3:A.eI
x=B.af(x,A.A,1)
if(k)w=A.fk
else w=d?A.X:A.Z
w=B.ai(A.kW,w,t,t,16)
if(k)k=A.fk
else k=d?A.X:A.Z
l=B.f2(!1,A.au,!0,t,B.bT(!1,n,!0,B.i_(B.E(B.a([w,A.at,B.d("Timeline",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.bb,new B.D(m,t,x,l,t,t,A.z),D.EG,t,t,t,t,A.f1,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cvQ(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cF)
x=B.o(8)
n=u.y?B.r(51,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):A.K
m=B.o(8)
k=u.y
if(k)w=A.cX
else w=d?A.b3:A.eI
w=B.af(w,A.A,1)
if(k)v=A.cX
else v=d?A.X:A.Z
v=B.ai(A.Ta,v,t,t,16)
if(k)k=A.cX
else k=d?A.X:A.Z
m=B.E(B.a([o,A.aH,l,A.ad,B.f2(!1,A.au,!0,t,B.bT(!1,x,!0,B.i_(B.E(B.a([v,A.at,B.d("Scatter Correlation",t,t,t,t,t,B.l(t,t,k,t,t,t,t,t,t,t,t,12,t,t,A.B,t,t,!0,t,t,t,t,t,t,t,t),t,t,t)],q),A.r,A.k,A.J,0,t,t),t,A.bb,new B.D(n,t,w,m,t,t,A.z),D.EG,t,t,t,t,A.f1,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cvR(u),t,t,t,t,t,t,t),A.t,A.K,0,t,t,t,t,t,A.cF)],q),A.r,A.k,A.J,0,t,t)
o=d?D.arS:A.bB
return B.B(t,B.cE(A.ik,B.a([p,m,B.dK(F.Uc,F.afd,u.gbhp(),B.ca(t,t,o,t,t,t,t,t,t,A.i,t,t,A.dJ,t,new B.aO(B.o(8),A.G),t,t,t,A.dB,t))],q),A.cA,A.Y,A.a5,10,16),A.t,t,t,new B.D(f,t,r,s,t,t,A.z),t,t,t,t,A.jU,t,t,t)},
a97(d,e,f){var x,w,v,u,t=null,s=this.x===d,r=B.o(8)
if(s)x=A.bB
else x=e?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rs
w=B.o(8)
v=s?A.B:A.aN
if(s)u=A.i
else u=e?A.X:A.jM
return B.bT(!1,r,!0,B.B(t,B.d(f,t,t,t,t,t,B.l(t,t,u,t,t,t,t,t,t,t,t,12,t,t,v,t,t,!0,t,t,t,t,t,t,t,t),t,t,t),A.t,t,t,new B.D(x,t,t,w,t,t,A.z),t,t,t,t,A.rU,t,t,t),t,!0,t,t,t,t,t,t,t,t,t,t,t,new C.cwy(this,s,d),t,t,t,t,t,t,t)},
aYk(d,e,f,g,h){var x,w,v,u,t,s,r=this,q=null,p=e?380:460,o=B.o(16),n=B.af(g,A.A,1),m=B.a([new B.aZ(0,A.a3,B.r(10,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255),A.fX,10)],y.V)
if(r.y){x=r.r
x=x.length!==0?x[0]:q
x=x==null?q:x.d
if(x==null)x="Device 1"
w=r.gaxA()
w=w==null?q:w.d
if(w==null)w="Device 2"
w="Correlation Scatter: "+x+" (X) vs "+w+" (Y)"
x=w}else{x=r.w
x="Synchronized Time-Series: "+C.Sf(x)+" ("+C.zm(x)+")"}w=y.p
x=B.a([B.d(x,q,q,q,q,q,B.l(q,q,h,q,q,q,q,q,q,q,q,e?13:15,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q)],w)
if(!r.y){v=r.r.length
u=J.jZ(v,y.l)
for(t=0;t<v;++t){s=r.r[t]
u[t]=B.E(B.a([B.B(q,q,A.t,q,q,new B.D(D.pt[A.v.aK(t,8)],q,q,q,q,q,A.aU),q,10,q,q,q,q,q,10),A.iQ,B.d(s.d,q,q,q,q,q,I.B2,q,q,q)],w),A.r,A.k,A.J,0,q,q)}x.push(B.cE(A.a5,u,A.bw,A.Y,A.a5,6,8))}x=B.cE(A.ik,x,A.cA,A.Y,A.a5,8,12)
if(r.z)s=D.aqh
else{s=r.Q
if(s!=null)s=B.bz(B.d(s,q,q,q,q,q,A.aeg,q,q,q),q,q)
else if(A.f.e_(r.as,new C.cvN()))s=D.aqk
else s=r.y?r.aZL(d,h):r.b_c(d,h)}return B.B(q,B.L(B.a([x,A.ae,B.a8(s,1,q)],w),A.D,q,A.k,A.m,0,A.y),A.t,q,q,new B.D(f,q,n,o,m,q,A.z),q,p,q,q,A.cm,q,q,q)},
b_c(d,e){var x,w,v,u,t,s,r,q,p,o,n=this,m=null,l=n.x
if(l===1)x=B.ba("HH:mm",m)
else x=l===7?B.ba("MM/dd HH:mm",m):B.ba("MM/dd",m)
l=n.ch
l===$&&B.b()
w=n.CW
w===$&&B.b()
v=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
u=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
v=B.BR(A.dg,x,A.p_,!0,m,A.eK,!0,A.e2,0,u,new B.lN(m,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),A.iN,m,m,A.hO,A.iO,A.k4,new B.mV("Timestamp (IST)",v))
u=n.w
t=C.Sf(u)
u=C.zm(u)
s=B.l(m,m,d?A.X:A.ac,m,m,m,m,m,m,m,m,11,m,m,A.B,m,m,!0,m,m,m,m,m,m,m,m)
r=B.l(m,m,d?A.X:A.Z,m,m,m,m,m,m,m,m,10,m,m,m,m,m,!0,m,m,m,m,m,m,m,m)
u=B.qw(A.dg,m,r,new B.lN(m,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),m,m,A.hO,m,!1,new B.mV(t+" ("+u+")",s))
t=B.a([],y.D)
for(s=y.e,r=y.k,q=0;p=n.r,q<p.length;++q){o=n.as
o=q<o.length?o[q]:D.bEu
p=p[q]
t.push(L.aBS(D.pt[A.v.aK(q,8)],o,D.bLu,p.d,2.5,new C.cw6(),m,new C.cw7(),s,r))}return B.uR(A.i8,m,A.k3,A.ct,A.K,0.7,v,u,t,m,l,w)},
aZL(d,e){var x,w,v,u,t,s=this,r=null,q=s.at,p=B.P(q).i("a6<1>"),o=B.N(new B.a6(q,new C.cw_(),p),p.i("F.E"))
q=B.aD3(A.ds,r,3000,!0,r,r)
p=s.CW
p===$&&B.b()
x=s.r
x=x.length!==0?x[0]:r
x=x==null?r:x.d
if(x==null)x="Station A"
w=C.zm(s.w)
v=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
u=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
x=B.qw(A.dg,r,u,new B.lN(r,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hO,r,!1,new B.mV(x+" ["+w+"]",v))
w=s.gaxA()
w=w==null?r:w.d
if(w==null)w="Station B"
v=C.zm(s.w)
u=B.l(r,r,d?A.X:A.ac,r,r,r,r,r,r,r,r,11,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r)
t=B.l(r,r,d?A.X:A.Z,r,r,r,r,r,r,r,r,10,r,r,r,r,r,!0,r,r,r,r,r,r,r,r)
return B.uR(A.i8,r,A.k3,A.ct,A.K,0.7,x,B.qw(A.dg,r,t,new B.lN(r,0.7,d?A.di:B.r(15,A.u.j()>>>16&255,A.u.j()>>>8&255,A.u.j()&255)),r,r,A.hO,r,!1,new B.mV(w+" ["+v+"]",u)),B.a([H.d0w(A.DV,o,D.bLt,"Synchronized Observation",r,new C.cw0(),new C.cw1(),y.F,y.r)],y.D),q,r,p)}}
C.Q5.prototype={
aa(){return new C.aUB()},
bGJ(d,e){return this.w.$1(e)}}
C.aUB.prototype={
J(d){var x,w,v,u,t,s,r,q,p,o=this,n=null,m={},l=o.a,k=l.e,j=k?A.ew:A.i,i=k?A.i:A.ch,h=k?A.ca:A.bh
m.a=m.b=m.c=0
for(l=J.aq(l.c);l.q();){x=l.gD(l).c
if(B.n1(x))++m.a
else if(B.pj(x))++m.c
else ++m.b}w=B.a(["All","ANNAM","Partnership","Testing"],y.s)
v=J.eU(o.a.c,new C.cDX(o,new C.cE2())).aZ(0)
l=B.aB(d,n,y.w).w
x=k?A.dk:A.eI
x=B.bz(B.B(n,n,A.t,n,n,new B.D(x,n,n,B.o(2),n,n,A.z),n,4,n,n,n,n,n,48),n,n)
u=y.p
t=B.E(B.a([B.d(o.a.f,n,n,n,n,n,B.l(n,n,i,n,n,n,n,n,n,n,n,18,n,n,A.B,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),B.bE(i,n,n,A.xD,n,n,new C.cDY(d),n,n,n,n,n)],u),A.r,A.aG,A.m,0,n,n)
s=B.l(n,n,i,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
r=B.l(n,n,h,n,n,n,n,n,n,n,n,13,n,n,n,n,n,!0,n,n,n,n,n,n,n,n)
q=B.ai(A.dx,o.a.r,n,n,n)
p=k?B.r(15,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.rs
s=B.d2(n,A.aq,!1,n,!0,A.U,n,B.d4(),n,n,n,n,n,n,2,B.d8(n,new B.bJ(4,B.o(12),A.G),n,A.lR,n,n,n,n,!0,n,n,n,n,n,n,p,!0,n,n,n,n,n,n,n,n,n,n,n,n,n,r,"Search by station name, ID, or district...",n,n,n,n,n,n,n,n,n,!0,!0,!1,n,q,n,n,n,n,n,n,n,n,n,n,n,n),A.O,!0,n,!0,n,!1,n,A.aK,n,n,n,n,n,n,n,n,1,n,n,!1,"\u2022",n,new C.cDZ(o),n,n,n,!1,n,n,!1,n,!0,n,A.aw,n,n,n,n,n,n,n,n,n,n,n,s,!0,A.ak,n,A.aQ,n,n,n,n)
q=y.b
r=B.N(new B.H(w,new C.cE_(o,k,new C.cE1(m,o)),q),q.i("aw.E"))
r=B.cp(B.E(r,A.r,A.k,A.m,0,n,n),n,A.O,n,A.mI,n,A.Y)
q=v.length
return B.B(n,B.L(B.a([x,A.as,t,A.ae,s,A.ae,r,E.QF,B.a8(q===0?B.bz(B.d("No matching stations found.",n,n,n,n,n,B.l(n,n,h,n,n,n,n,n,n,n,n,n,n,n,n,n,n,!0,n,n,n,n,n,n,n,n),n,n,n),n,n):B.oA(new C.cE0(o,v,i,h),q,n,n,A.ah,!1),1,n)],u),A.D,n,A.k,A.m,0,A.y),A.t,n,n,new B.D(j,n,n,A.ve,n,n,A.z),n,l.a.b*0.85,n,n,A.azW,n,n,n)}}
var z=a.updateTypes(["W(kW)","kW()","a9(rj)","W(rj)","ao<~>()","W(Q<m7>)","c(kW)","a9(rj,A)","A(kW,kW)","A(m7,m7)","rj(aj)","m(a1,wv)","~()","ao<Q<O<c,@>>>(kW)","Q<m7>(Q<O<c,@>>)","Q5(a1)","~(kW)","ad(oi)","aj(m7,A)","a9(m7,A)","W(kW,c)"])
C.bC5.prototype={
$1(d){return B.d9(B.bg(d,0,null),null).ei(new C.bC4(d))},
$S:86}
C.bC4.prototype={
$1(d){B.d_().$1("Error fetching station activity "+this.a+": "+B.f(d))
return B.w7('{"devices":[]}',500)},
$S:64}
C.bC6.prototype={
$2(d,e){var x=d.x
if(x!==e.x)return x?-1:1
return A.d.b9(d.d,e.d)},
$S:z+8}
C.bC0.prototype={
$1(d){if(d==null)return null
if(typeof d=="number")return d
return B.b4(J.n(d))},
$S:519}
C.bC1.prototype={
$1(d){var x,w,v,u,t,s,r,q,p,o
for(x=d.length,w=this.a,v=J.Z(w),u=this.b,t=0;s=d.length,t<s;d.length===x||(0,B.T)(d),++t){r=d[t]
if(v.aq(w,r)&&v.h(w,r)!=null){q=u.$1(v.h(w,r))
if(q!=null)return q}}for(t=0;t<d.length;d.length===s||(0,B.T)(d),++t){p=d[t].toLowerCase()
for(x=v.geO(w),x=x.gao(x);x.q();){o=x.gD(x)
if(o.a.toLowerCase()===p&&o.b!=null){q=u.$1(o.b)
if(q!=null)return q}}}return null},
$S:1544}
C.bC2.prototype={
$2(d,e){return d.a.b9(0,e.a)},
$S:z+9}
C.bBK.prototype={
$1(d){return J.eP(d)},
$S:z+5}
C.bBM.prototype={
$1(d){var x=A.v.bA(this.a.a,1000)
return new B.aj(B.ea(A.j.T(d.a/x)*x,0,!1),0,!1)},
$S:1545}
C.bBL.prototype={
$1(d){var x=this.a,w=B.P(x).i("H<1,a9?>"),v=B.N(new B.H(x,new C.bBJ(d),w),w.i("aw.E"))
x=v.length
w=x!==0?v[0]:null
x=x>1?v[1]:null
return new C.rj(d,w,x,v)},
$S:z+10}
C.bBJ.prototype={
$1(d){return J.h(d,this.a)},
$S:1546}
C.bBN.prototype={
$1(d){return d.b!=null},
$S:z+3}
C.bBO.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBP.prototype={
$1(d){return d.c!=null},
$S:z+3}
C.bBT.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBU.prototype={
$2(d,e){return d+e},
$S:15}
C.bBV.prototype={
$2(d,e){return d+e},
$S:15}
C.bBW.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.bBX.prototype={
$1(d){var x,w=d.b
w.toString
x=d.c
x.toString
return w-x},
$S:z+2}
C.bBY.prototype={
$2(d,e){return d+e},
$S:15}
C.bBZ.prototype={
$1(d){return Math.abs(d)},
$S:1}
C.bC_.prototype={
$1(d){var x=d.b
x.toString
return x},
$S:z+2}
C.bBQ.prototype={
$2(d,e){return d+e},
$S:15}
C.bBR.prototype={
$1(d){var x=d.c
x.toString
return x},
$S:z+2}
C.bBS.prototype={
$2(d,e){return d+e},
$S:15}
C.bC8.prototype={
$1(d){var x=this.a
return d+"_"+C.Sf(x)+" ("+C.zm(x)+")"},
$S:7}
C.bC9.prototype={
$1(d){var x=this.a.e,w=d<x.length?x[d]:null
x=w==null?null:A.j.P(w,2)
return x==null?"":x},
$S:120}
C.cwA.prototype={
$1(d){return d.c},
$S:z+6}
C.cwe.prototype={
$0(){var x=this.a
x.e=!0
x.f=null},
$S:0}
C.cwf.prototype={
$0(){var x=this.a
x.e=!1
x.f="No telemetry stations currently reporting. Please check network."},
$S:0}
C.cwg.prototype={
$1(d){var x=this.a.a.c
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cwk.prototype={
$0(){return J.f5(this.a)},
$S:z+1}
C.cwl.prototype={
$1(d){var x=this.a.a.d
return d.c.toUpperCase()===x.toUpperCase()||d.d.toUpperCase()===x.toUpperCase()},
$S:z+0}
C.cwm.prototype={
$0(){var x=this.a,w=J.Z(x)
return w.gE(x)>1?w.h(x,1):w.gS(x)},
$S:z+1}
C.cwn.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cwo.prototype={
$1(d){return d.c===this.a},
$S:z+0}
C.cwp.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"punjab")||A.d.u(d.c,"PJ")||A.d.m(d.r.toLowerCase(),"punjab")},
$S:z+0}
C.cwq.prototype={
$1(d){return A.d.m(d.w.toLowerCase(),"kerala")||A.d.u(d.c,"KR")||A.d.m(d.r.toLowerCase(),"kerala")},
$S:z+0}
C.cwr.prototype={
$1(d){return d.c!==this.a.c},
$S:z+0}
C.cwh.prototype={
$0(){return J.h(this.a,1)},
$S:z+1}
C.cwi.prototype={
$0(){var x=this.b
x.d=this.c
x.r=this.a.a
x.e=!1},
$S:0}
C.cwj.prototype={
$0(){var x=this.a
x.e=!1
x.f="Error loading stations: "+B.f(this.b)},
$S:0}
C.cw9.prototype={
$0(){var x=this.a
x.z=!0
x.Q=null},
$S:0}
C.cwa.prototype={
$1(d){return C.bC7(this.a,d.c)},
$S:z+13}
C.cwb.prototype={
$1(d){return C.dnY(d,this.a.w)},
$S:z+14}
C.cwc.prototype={
$0(){var x=this.a
x.as=this.b
x.at=this.c
x.z=!1},
$S:0}
C.cwd.prototype={
$0(){var x=this.a
x.z=!1
x.Q="Failed to load telemetry series: "+B.f(this.b)},
$S:0}
C.cwB.prototype={
$0(){var x=this.a.r,w=x[0]
x[0]=x[1]
x[1]=w},
$S:0}
C.cww.prototype={
$1(d){var x=this,w=x.a,v=w.d,u=x.b,t=u?null:w.r[x.c],s=u?"Add Device to Compare (#"+(w.r.length+1)+")":"Select Device #"+(x.c+1)
return new C.Q5(v,t,x.d,s,x.e,new C.cwv(w,d,u,x.c),null)},
$S:z+15}
C.cwv.prototype={
$1(d){var x,w=this
B.aG(w.b,!1).aS(null)
if(w.c){x=w.a
if(A.f.cw(x.r,new C.cws(d))){x=x.c
x.toString
B.cc(x,!0,d.d+" is already in the comparison list.","Already Selected")
return}x.t(new C.cwt(x,d))}else{x=w.a
x.t(new C.cwu(x,w.d,d))}x.v7()
x.qM()},
$S:z+16}
C.cws.prototype={
$1(d){return d.c===this.a.c},
$S:z+0}
C.cwt.prototype={
$0(){this.a.r.push(this.b)},
$S:0}
C.cwu.prototype={
$0(){this.a.r[this.b]=this.c},
$S:0}
C.cwz.prototype={
$0(){A.f.eJ(this.a.r,this.b)},
$S:0}
C.cvC.prototype={
$1(d){return A.d.u(d.c,"PJ")||A.d.m(d.w.toLowerCase(),"punjab")},
$S:z+0}
C.cvD.prototype={
$0(){return J.f5(this.a.d)},
$S:z+1}
C.cvE.prototype={
$1(d){return A.d.u(d.c,"KR")||A.d.m(d.w.toLowerCase(),"kerala")},
$S:z+0}
C.cvF.prototype={
$0(){return J.m0(this.a.d)},
$S:z+1}
C.cvG.prototype={
$1(d){return A.d.u(d.c,"CP")||A.d.m(d.f.toLowerCase(),"campus")||A.d.m(d.d,"CP")},
$S:z+0}
C.cvH.prototype={
$0(){return J.f5(this.a.d)},
$S:z+1}
C.cvI.prototype={
$1(d){var x=d.c
return A.d.u(x,"PJ")||A.d.m(d.f.toLowerCase(),"agri")||A.d.u(x,"WJ")},
$S:z+0}
C.cvJ.prototype={
$0(){return J.m0(this.a.d)},
$S:z+1}
C.cvK.prototype={
$1(d){return A.d.u(d.c,"PJ")},
$S:z+0}
C.cvL.prototype={
$1(d){return A.d.u(d.c,"KR")},
$S:z+0}
C.cvM.prototype={
$0(){var x=this.a,w=x.b
w.toString
x=x.a
x.toString
this.b.r=B.a([w,x],y.B)},
$S:0}
C.cw8.prototype={
$1(d){return d.d},
$S:z+6}
C.cvX.prototype={
$0(){return this.a.a4j("punjab_kerala")},
$S:0}
C.cvY.prototype={
$0(){return this.a.a4j("campus_farm")},
$S:0}
C.cvZ.prototype={
$0(){return this.a.a4j("same_cluster")},
$S:0}
C.cw4.prototype={
$0(){return this.a.atY(null)},
$S:0}
C.cw5.prototype={
$2(a7,a8){var x,w,v,u,t,s,r,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1,a2,a3,a4,a5=this,a6=null
if(a5.b)x=a8.b
else{w=a8.b
x=w>=1100?(w-24)/3:(w-12)/2}w=a5.a
v=w.r.length
u=J.jZ(v,y.l)
for(t=y.p,s=y.V,r=a5.c,q=a5.d,p=a5.f,o=a5.r,n=0;n<v;++n){m=w.r
l=m[n]
k=n===0?"DEVICE 1 (PRIMARY)":"DEVICE "+(n+1)+" (COMPARISON)"
j=D.pt[A.v.aK(n,8)]
m=m.length>2?new C.cw2(w,n):a6
i=C.O7(l.y,w.w)
if(i==null&&n<w.as.length){h=w.as[n]
g=J.Z(h)
if(g.gbt(h))i=g.ga8(h).b}g=new B.c1(16,16)
f=new B.c1(16,16)
e=new B.aI(B.r(A.j.T(255*(r?0.45:0.6)),j.j()>>>16&255,j.j()>>>8&255,j.j()&255),2,A.A,-1)
d=B.a([new B.aZ(0,A.a3,B.r(15,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.dc,10)],s)
a0=B.B(a6,a6,A.t,a6,a6,new B.D(j,a6,a6,a6,B.a([new B.aZ(0,A.a3,B.r(153,j.j()>>>16&255,j.j()>>>8&255,j.j()&255),A.M,6)],s),a6,A.aU),a6,10,a6,a6,a6,a6,a6,10)
k=B.E(B.a([a0,A.a2,B.d(k,a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,1,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.m,0,a6,a6)
a0=B.r(31,j.j()>>>16&255,j.j()>>>8&255,j.j()&255)
a1=new B.c1(6,6)
j=B.a([B.B(a6,B.E(B.a([B.d("Change",a6,a6,a6,a6,a6,new B.K(!0,j,a6,a6,a6,a6,11,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),A.at,B.ai(A.he,j,a6,a6,16)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a0,a6,a6,new B.e9(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.eN,a6,a6,a6)],t)
if(m!=null){a0=new B.c1(6,6)
a1=new B.c1(6,6)
A.f.B(j,B.a([A.ad,B.bT(!1,new B.e9(a0,a0,a0,a0),!0,B.B(a6,D.aLq,A.t,a6,a6,new B.D(B.r(A.j.T(25.5),A.bY.j()>>>16&255,A.bY.j()>>>8&255,A.bY.j()&255),a6,a6,new B.e9(a1,a1,a1,a1),a6,a6,A.z),a6,a6,a6,a6,A.fP,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,m,a6,a6,a6,a6,a6,a6,a6)],t))}m=B.a([B.E(B.a([k,B.E(j,A.r,A.k,A.J,0,a6,a6)],t),A.r,A.aG,A.m,0,a6,a6),A.ae],t)
k=B.d(l.d,a6,1,A.a1,a6,a6,new B.K(!0,p,a6,a6,a6,a6,18,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
j=B.ai(A.m4,o,a6,a6,14)
a0=l.r
if(!(a0.length!==0)){a0=l.w
a0=a0.length!==0?a0:"Active Weather Node"}j=B.E(B.a([j,A.at,new B.dw(1,A.c8,B.d(a0,a6,1,A.a1,a6,a6,new B.K(!0,o,a6,a6,a6,a6,12,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6),a6)],t),A.r,A.k,A.m,0,a6,a6)
a0=C.Sf(w.w)
a0=B.d("LIVE "+a0.toUpperCase(),a6,a6,a6,a6,a6,new B.K(!0,o,a6,a6,a6,a6,10,A.B,a6,0.5,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)
a1=i!=null?A.j.P(i,1)+" "+C.zm(w.w):"Updating..."
a0=B.L(B.a([a0,A.bu,B.d(a1,a6,a6,a6,a6,a6,new B.K(!0,p,a6,a6,a6,a6,16,A.b7,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.D,a6,A.k,A.m,0,A.y)
l=l.x
if(l)a1=r?B.r(38,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):A.oF
else a1=r?B.r(51,A.bl.j()>>>16&255,A.bl.j()>>>8&255,A.bl.j()&255):A.iw
a2=new B.c1(6,6)
a3=B.ai(D.aHn,l?A.cX:A.bl,a6,a6,8)
a4=l?"ONLINE":"OFFLINE"
if(l)l=r?A.cX:A.oA
else l=A.bl
A.f.B(m,B.a([k,A.b_,j,G.oN,B.E(B.a([a0,B.B(a6,B.E(B.a([a3,A.ad,B.d(a4,a6,a6,a6,a6,a6,new B.K(!0,l,a6,a6,a6,a6,10,A.B,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6),a6,a6,a6)],t),A.r,A.k,A.J,0,a6,a6),A.t,a6,a6,new B.D(a1,a6,a6,new B.e9(a2,a2,a2,a2),a6,a6,A.z),a6,a6,a6,a6,A.eN,a6,a6,a6)],t),A.r,A.aG,A.m,0,a6,a6)],t))
u[n]=new B.cI(x,a6,B.bT(!1,new B.e9(g,g,g,g),!0,B.B(a6,B.L(m,A.D,a6,A.k,A.m,0,A.y),A.t,a6,a6,new B.D(q,a6,new B.dQ(e,e,e,e),new B.e9(f,f,f,f),d,a6,A.z),a6,a6,a6,a6,A.kP,a6,a6,a6),a6,!0,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,a6,new C.cw3(w,n),a6,a6,a6,a6,a6,a6,a6),a6)}return B.cE(A.a5,u,A.bw,A.Y,A.a5,12,12)},
$S:98}
C.cw3.prototype={
$0(){return this.a.atY(this.b)},
$S:0}
C.cw2.prototype={
$0(){return this.a.bmT(this.b)},
$S:0}
C.cvU.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcG(v).at
x.toString
v=A.f.gcG(v).Q
v.toString
w.jF(A.j.bk(x-200,0,v),A.ey,A.eL)}},
$S:0}
C.cvV.prototype={
$1(d){var x,w,v,u,t,s,r,q,p=this,o=null,n=p.a,m=n.w===d,l=B.o(20)
if(m)x=A.bB
else x=p.b?p.c:A.i
w=B.o(20)
if(m)v=A.fk
else v=p.b?A.b3:A.eI
v=B.af(v,A.A,m?1.5:1)
u=m?B.a([new B.aZ(0,A.a3,B.r(A.j.T(76.5),A.fk.j()>>>16&255,A.fk.j()>>>8&255,A.fk.j()&255),A.cG,8)],y.V):o
t=B.d(C.deO(d),o,o,o,o,o,A.ld,o,o,o)
s=C.Sf(d)
r=m?A.B:A.a7
if(m)q=A.i
else q=p.b?A.i:A.dh
r=B.d(s,o,o,o,o,o,B.l(o,o,q,o,o,o,o,o,o,o,o,12,o,o,r,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)
q=C.zm(d)
if(m)s=B.r(217,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255)
else s=p.b?A.c7:A.dj
return new B.ad(A.lQ,B.f2(!1,A.au,!0,o,B.bT(!1,l,!0,B.i_(B.E(B.a([t,A.ad,r,A.at,B.d("("+q+")",o,o,o,o,o,B.l(o,o,s,o,o,o,o,o,o,o,o,11,o,o,A.aN,o,o,!0,o,o,o,o,o,o,o,o),o,o,o)],y.p),A.r,A.k,A.J,0,o,o),o,A.bb,new B.D(x,o,v,w,u,o,A.z),A.QK,o,o,o,o,A.n9,o,o,o),o,!0,o,o,o,o,o,o,o,o,o,o,o,new C.cvT(n,d),o,o,o,o,o,o,o),A.t,A.K,0,o,o,o,o,o,A.cF),o)},
$S:z+17}
C.cvT.prototype={
$0(){var x=this.a
x.t(new C.cvS(x,this.b))
x.qM()},
$S:0}
C.cvS.prototype={
$0(){this.a.w=this.b},
$S:0}
C.cvW.prototype={
$0(){var x,w=this.a.ay,v=w.f
if(v.length!==0){x=A.f.gcG(v).at
x.toString
v=A.f.gcG(v).Q
v.toString
w.jF(A.j.bk(x+200,0,v),A.ey,A.eL)}},
$S:0}
C.cvQ.prototype={
$0(){var x=this.a
if(x.y)x.t(new C.cvP(x))},
$S:0}
C.cvP.prototype={
$0(){return this.a.y=!1},
$S:0}
C.cvR.prototype={
$0(){var x=this.a
if(!x.y)x.t(new C.cvO(x))},
$S:0}
C.cvO.prototype={
$0(){return this.a.y=!0},
$S:0}
C.cwy.prototype={
$0(){if(!this.b){var x=this.a
x.t(new C.cwx(x,this.c))
x.qM()}},
$S:0}
C.cwx.prototype={
$0(){return this.a.x=this.b},
$S:0}
C.cvN.prototype={
$1(d){return J.eP(d)},
$S:z+5}
C.cw6.prototype={
$2(d,e){return d.a},
$S:z+18}
C.cw7.prototype={
$2(d,e){return d.b},
$S:z+19}
C.cw_.prototype={
$1(d){return d.b!=null&&d.c!=null},
$S:z+3}
C.cw0.prototype={
$2(d,e){var x=d.b
x.toString
return x},
$S:z+7}
C.cw1.prototype={
$2(d,e){var x=d.c
x.toString
return x},
$S:z+7}
C.cE1.prototype={
$1(d){var x=this
switch(d){case"All":return"All ("+J.as(x.b.a.c)+")"
case"ANNAM":return"ANNAM ("+x.a.c+")"
case"Partnership":return"Partnership ("+x.a.b+")"
case"Testing":return"Testing ("+x.a.a+")"
default:return d}},
$S:7}
C.cE2.prototype={
$2(d,e){var x
if(e==="All")return!0
if(e==="Testing")return B.n1(d.c)
if(e==="ANNAM"){x=d.c
return B.pj(x)&&!B.n1(x)}if(e==="Partnership"){x=d.c
return!B.pj(x)&&!B.n1(x)}return!0},
$S:z+20}
C.cDX.prototype={
$1(d){var x=this.a,w=this.b.$2(d,x.e),v=x.d.toLowerCase(),u=v.length===0||A.d.m(d.d.toLowerCase(),v)||A.d.m(d.c.toLowerCase(),v)||A.d.m(d.r.toLowerCase(),v)||A.d.m(d.w.toLowerCase(),v)
return w&&u},
$S:z+0}
C.cDY.prototype={
$0(){B.aG(this.a,!1).aS(null)
return null},
$S:0}
C.cDZ.prototype={
$1(d){var x=this.a
x.t(new C.cDW(x,d))},
$S:6}
C.cDW.prototype={
$0(){return this.a.d=this.b},
$S:0}
C.cE_.prototype={
$1(d){var x,w,v,u,t,s,r=this,q=null,p=r.a,o=p.e===d,n=B.o(24)
if(o)x=r.b?D.arZ:A.dh
else x=A.K
w=B.o(24)
if(o)v=A.K
else v=r.b?B.r(89,A.i.j()>>>16&255,A.i.j()>>>8&255,A.i.j()&255):A.dG
v=B.af(v,A.A,1)
u=y.p
t=B.a([],u)
if(o)A.f.B(t,B.a([E.GP,A.ad],u))
u=r.c.$1(d)
if(o)s=A.i
else s=r.b?A.i:A.ch
t.push(B.d(u,q,q,q,q,q,B.l(q,q,s,q,q,q,q,q,q,q,q,13,q,q,A.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q))
return new B.ad(D.az3,B.f2(!1,A.au,!0,q,B.bT(!1,n,!0,B.i_(B.E(t,A.r,A.k,A.J,0,q,q),q,A.bb,new B.D(x,q,v,w,q,q,A.z),D.EG,q,q,q,q,A.wG,q,q,q),q,!0,q,q,q,q,q,q,q,q,q,q,q,new C.cDV(p,d),q,q,q,q,q,q,q),A.t,A.K,0,q,q,q,q,q,A.cF),q)},
$S:174}
C.cDV.prototype={
$0(){var x=this.a
x.t(new C.cDT(x,this.b))},
$S:0}
C.cDT.prototype={
$0(){return this.a.e=this.b},
$S:0}
C.cE0.prototype={
$2(d,e){var x,w,v,u,t,s=this,r=null,q=s.b[e],p=s.a,o=p.a,n=o.d
n=n==null?r:n.c
x=n===q.c
n=B.o(10)
o=o.r
o=B.r(31,o.j()>>>16&255,o.j()>>>8&255,o.j()&255)
w=q.x
v=w?B.r(38,A.cX.j()>>>16&255,A.cX.j()>>>8&255,A.cX.j()&255):B.r(38,A.bl.j()>>>16&255,A.bl.j()>>>8&255,A.bl.j()&255)
v=B.B(r,B.ai(A.k_,w?A.cX:A.bl,r,r,20),A.t,r,r,new B.D(v,r,r,r,r,r,A.aU),r,36,r,r,r,r,r,36)
u=B.d(q.d,r,r,r,r,r,B.l(r,r,s.c,r,r,r,r,r,r,r,r,14,r,r,A.B,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=q.f
w=w.length!==0?w:"Weather Node"
t=q.r
t=t.length!==0?t:q.w
t=B.d(w+"  \u2022  "+t,r,r,r,r,r,B.l(r,r,s.d,r,r,r,r,r,r,r,r,12,r,r,r,r,r,!0,r,r,r,r,r,r,r,r),r,r,r)
w=x?B.ai(A.j9,p.a.r,r,r,20):r
return B.f1(!1,r,r,r,!0,r,r,r,!0,r,v,r,r,r,r,new C.cDU(p,q),x,r,o,new B.aO(n,A.G),r,r,t,r,u,r,w,r)},
$S:63}
C.cDU.prototype={
$0(){return this.a.a.bGJ(0,this.b)},
$S:0};(function installTearOffs(){var x=a._instance_2u,w=a._instance_0u
var v
x(v=C.ah8.prototype,"gb_k","b_l",11)
w(v,"gbgh","EP",4)
w(v,"gbhq","qM",4)
w(v,"gbqS","bqT",12)
w(v,"gbhp","Vd",4)})();(function inheritance(){var x=a.inheritMany,w=a.inherit
x(B.k,[C.kW,C.m7,C.rj,C.b5o])
w(C.oi,B.Ec)
x(B.m6,[C.bC5,C.bC4,C.bC0,C.bC1,C.bBK,C.bBM,C.bBL,C.bBJ,C.bBN,C.bBO,C.bBP,C.bBT,C.bBW,C.bBX,C.bBZ,C.bC_,C.bBR,C.bC8,C.bC9,C.cwA,C.cwg,C.cwl,C.cwn,C.cwo,C.cwp,C.cwq,C.cwr,C.cwa,C.cwb,C.cww,C.cwv,C.cws,C.cvC,C.cvE,C.cvG,C.cvI,C.cvK,C.cvL,C.cw8,C.cvV,C.cvN,C.cw_,C.cE1,C.cDX,C.cDZ,C.cE_])
x(B.tR,[C.bC6,C.bC2,C.bBU,C.bBV,C.bBY,C.bBQ,C.bBS,C.cw5,C.cw6,C.cw7,C.cw0,C.cw1,C.cE2,C.cE0])
x(B.am,[C.GX,C.Q5])
x(B.ap,[C.ah8,C.aUB])
x(B.rx,[C.cwe,C.cwf,C.cwk,C.cwm,C.cwh,C.cwi,C.cwj,C.cw9,C.cwc,C.cwd,C.cwB,C.cwt,C.cwu,C.cwz,C.cvD,C.cvF,C.cvH,C.cvJ,C.cvM,C.cvX,C.cvY,C.cvZ,C.cw4,C.cw3,C.cw2,C.cvU,C.cvT,C.cvS,C.cvW,C.cvQ,C.cvP,C.cvR,C.cvO,C.cwy,C.cwx,C.cDY,C.cDW,C.cDV,C.cDT,C.cDU])})()
B.wX(b.typeUniverse,JSON.parse('{"oi":{"M":[]},"Q5":{"am":[],"m":[]},"GX":{"am":[],"m":[]},"ah8":{"ap":["GX"]},"aUB":{"ap":["Q5"]}}'))
var y=(function rtii(){var x=B.an
return{F:x("rj"),e:x("m7"),k:x("aj"),A:x("I<rj>"),V:x("I<aZ>"),D:x("I<jA<@,@>>"),o:x("I<m7>"),G:x("I<Q<m7>>"),K:x("I<O<aj,a9>>"),t:x("I<O<c,@>>"),B:x("I<kW>"),s:x("I<c>"),p:x("I<m>"),n:x("I<a9>"),Y:x("Q<m7>"),E:x("Q<O<c,@>>"),T:x("Q<kW>"),j:x("Q<@>"),P:x("O<c,@>"),M:x("H<oi,ad>"),b:x("H<c,ad>"),X:x("H<c,ao<hU>>"),w:x("kn"),z:x("nB"),q:x("hU"),m:x("kW"),N:x("c"),C:x("wr"),U:x("dT<a9>"),l:x("m"),i:x("a9"),I:x("@"),r:x("d3"),H:x("~")}})();(function constants(){var x=a.makeConstList
D.ajs=new B.F4(null,null)
D.alK=new B.aA(0,280,0,1/0)
D.N3=new B.aA(26,1/0,36,1/0)
D.NZ=new B.jj(null,null,null,null,null,A.fk,null,null,null,null)
D.cb0=new B.R("Aligning telemetry streams...",null,M.Kw,null,null,null,null,null,null,null,null)
D.bHb=x([D.NZ,A.ae,D.cb0],y.p)
D.aw6=new B.iG(A.ah,A.k,A.J,A.r,null,A.y,null,0,D.bHb,null)
D.aqh=new B.f_(A.a8,null,null,D.aw6,null)
D.c9d=new B.R("No historical telemetry points found for this range.",null,E.KB,null,null,null,null,null,null,null,null)
D.aqk=new B.f_(A.a8,null,null,D.c9d,null)
D.arI=new B.z(1,0.9568627450980393,0.9686274509803922,0.984313725490196,A.x)
D.arS=new B.z(1,0.11764705882352941,0.22745098039215686,0.37254901960784315,A.x)
D.arW=new B.z(1,0.11764705882352941,0.1803921568627451,0.23921568627450981,A.x)
D.arZ=new B.z(1,0.3333333333333333,0.37254901960784315,0.42745098039215684,A.x)
D.atK=new B.z(1,0.054901960784313725,0.10196078431372549,0.1411764705882353,A.x)
D.oG=new C.oi(0,"temperature")
D.rH=new C.oi(1,"humidity")
D.PM=new C.oi(2,"pressure")
D.axQ=new B.i4(10,0.8,null,null,null,A.cB,null)
D.axS=new B.i4(10,1,null,null,null,A.cS,null)
D.EG=new B.c4(16e4)
D.az3=new B.ac(0,0,10,0)
D.aHn=new B.a0(57699,"MaterialIcons",!1)
D.aLq=new B.a4(A.dK,14,A.am,null,null,null)
D.aLs=new B.a4(F.GF,16,null,null,null,null)
D.aOJ=new B.a4(A.t7,20,null,null,null,null)
D.aQ2=new B.a4(E.Sw,16,null,null,null,null)
D.aQa=new B.a4(K.Gy,54,A.bS,null,null,null)
D.aQg=new B.a4(A.G8,20,null,null,null,null)
D.bCf=x(["https://d1b09mxwt0ho4j.cloudfront.net/default/WS_Device_Activity","https://whnmva5pb4.execute-api.us-east-1.amazonaws.com/default/WS_Latest_Api"],y.s)
D.pt=x([A.fk,A.cX,A.Dg,A.Du,A.PG,A.lA,E.Dj,A.ra],B.an("I<z>"))
D.bEu=x([],y.o)
D.amG=new B.aZ(0,A.a3,A.dG,A.fX,8)
D.bFI=x([D.amG],y.V)
D.aw9=new C.oi(3,"windSpeed")
D.awa=new C.oi(4,"rainfall")
D.awb=new C.oi(5,"solar")
D.awc=new C.oi(6,"heatIndex")
D.awd=new C.oi(7,"dewPoint")
D.awe=new C.oi(8,"deltaT")
D.awf=new C.oi(9,"battery")
D.bG5=x([D.oG,D.rH,D.PM,D.aw9,D.awa,D.awb,D.awc,D.awd,D.awe,D.awf],B.an("I<oi>"))
D.bLt=new B.A_(!1,7,7,null,A.iy,A.i,1,null)
D.bLu=new B.A_(!1,4,4,null,A.iy,null,2,null)
D.c1O=new B.K(!0,A.dh,null,null,null,null,11.5,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c2m=new B.K(!0,A.dV,null,null,null,null,11.5,A.a7,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.aul=new B.z(1,0.7058823529411765,0.3254901960784314,0.03529411764705882,A.x)
D.c3k=new B.K(!0,D.aul,null,null,null,null,11.5,A.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c9h=new B.R("Add Device",null,A.dB,null,null,null,null,null,null,null,null)
D.ca7=new B.R("Swap 1 & 2",null,A.lf,null,null,null,null,null,null,null,null)})();(function staticFields(){$.d35=B.a([],y.s)})()};
(a=>{a["N1fiNp8A7tS3nVbSWchIYtOFeK4="]=a.current})($__dart_deferred_initializers__);