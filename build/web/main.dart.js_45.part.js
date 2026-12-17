((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,E,F,C={
d_i(d,e,f,g,h){return new C.Ho(d,e,f,h,null)},
cXa(d){var w,v,u,t,s,r=J.a2(d),q=r.h(d,"timestamp")
q=q==null?null:J.o(q)
if(q==null)q=""
w=r.h(d,"overall_flag")
w=w==null?null:J.o(w)
if(w==null)w="UNKNOWN"
v=r.h(d,"flagged_fields")
if(v==null){v=x.z
v=A.J(v,v)}u=x.N
t=x.z
v=A.dn(v,u,t)
s=A.jt(r.h(d,"interval_min"))
if(s!=null)B.j.bi(s)
r=r.h(d,"raw_snapshot")
return new C.BY(q,w,v,A.dn(r==null?A.J(t,t):r,u,t))},
Ho:function Ho(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
ahy:function ahy(d){var _=this
_.d=!0
_.e=!1
_.f=d
_.w=_.r=null
_.x=!1
_.y=150
_.z=!1
_.c=_.a=_.Q=null},
cyd:function cyd(d,e){this.a=d
this.b=e},
cyc:function cyc(d,e){this.a=d
this.b=e},
cya:function cya(d,e,f){this.a=d
this.b=e
this.c=f},
cy9:function cy9(){},
cyb:function cyb(d,e){this.a=d
this.b=e},
cy4:function cy4(d){this.a=d},
cy5:function cy5(){},
cy6:function cy6(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cy7:function cy7(d){this.a=d},
cy8:function cy8(d){this.a=d},
cyi:function cyi(d){this.a=d},
cyf:function cyf(d){this.a=d},
cyg:function cyg(d,e){this.a=d
this.b=e},
cyh:function cyh(d){this.a=d},
cye:function cye(d){this.a=d},
cxU:function cxU(){},
cxV:function cxV(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cxT:function cxT(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cy3:function cy3(d,e){this.a=d
this.b=e},
cxX:function cxX(d,e){this.a=d
this.b=e},
cxY:function cxY(d,e){this.a=d
this.b=e},
cxW:function cxW(d,e,f){this.a=d
this.b=e
this.c=f},
cxZ:function cxZ(){},
cy_:function cy_(){},
cy1:function cy1(){},
cy2:function cy2(){},
cy0:function cy0(){},
tp:function tp(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
BY:function BY(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.e=g},
cZD(d){var w=A.cQ8(d)
return w!=null&&w.Mp()}},D
J=c[1]
A=c[0]
B=c[2]
E=c[46]
F=c[14]
C=a.updateHolder(c[11],C)
D=c[45]
C.Ho.prototype={
aa(){return new C.ahy(A.a([],x.C))}}
C.ahy.prototype={
aB(){var w,v=this
v.aK()
w=$.fH.iv$
w===$&&A.b()
w.M3(v.gauu())
v.K9()
v.T6()},
p(){var w=$.fH.iv$
w===$&&A.b()
w.Pm(this.gauu())
this.aE()},
blI(d){var w,v,u=this,t=$.fH.iv$
t===$&&A.b()
t=t.a
w=A.y(t).i("bq<2>")
v=new A.bq(t,w).m(0,B.fU)||new A.bq(t,w).m(0,B.hh)
if(u.z!==v)if(u.c!=null)u.t(new C.cyd(u,v))
return!1},
T6(){var w=0,v=A.w(x.H),u=1,t=[],s=this,r,q,p,o,n,m,l,k
var $async$T6=A.x(function(d,e){if(d===1){t.push(e)
w=u}for(;;)switch(w){case 0:u=3
r=null
n=s.a
m=n.d
if(B.d.m(m,"#"))r=m
else r=n.c+"#"+m
q=A.bg("https://sqg9bdaim9.execute-api.us-east-1.amazonaws.com/default/getSpatialNeighbours?deviceId_topic="+A.ff(2,r,B.aQ,!1),0,null)
w=6
return A.e(A.d4(q,null),$async$T6)
case 6:p=e
if(p.b===200){if(s.c!=null)s.t(new C.cyc(s,p))}else A.d1().$1("Failed to fetch neighbors: "+p.b)
u=1
w=5
break
case 3:u=2
k=t.pop()
o=A.W(k)
A.d1().$1("Error fetching neighbors: "+A.f(o))
w=5
break
case 2:w=1
break
case 5:return A.u(null,v)
case 1:return A.t(t.at(-1),v)}})
return A.v($async$T6,v)},
avi(){var w="WS/Kerala/WS_",v="WS/Kerala/",u="WS/Kerala/WS",t=B.f.ga8(this.a.d.split("#"))
if(B.d.m(t,w))t=B.d.hB(t,w,v)
else if(B.d.m(t,u))t=B.d.hB(t,u,v)
return t},
K9(){var w=0,v=A.w(x.H),u=1,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$K9=A.x(function(d,e){if(d===1){t.push(e)
w=u}for(;;)switch(w){case 0:u=3
r=s.avi()
q=A.d30("https",y.a,"/default/IoT_QC_Api_Func",A.G(["device_id",s.a.c,"topic",r,"history","true","limit",""+s.y],x.N,x.z))
w=6
return A.e(A.d4(q,null),$async$K9)
case 6:p=e
if(p.b===200){l=p
o=B.a0.al(0,A.bC(A.bB(l.e)).al(0,l.w))
k=J.h(o,"records")
n=k==null?[]:k
if(s.c!=null)s.t(new C.cya(s,n,o))}else{l=A.ce("Failed to load records (Status: "+p.b+")")
throw A.i(l)}u=1
w=5
break
case 3:u=2
i=t.pop()
m=A.W(i)
if(s.c!=null)s.t(new C.cyb(s,m))
w=5
break
case 2:w=1
break
case 5:return A.u(null,v)
case 1:return A.t(t.at(-1),v)}})
return A.v($async$K9,v)},
T2(){var w=0,v=A.w(x.H),u,t=2,s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$T2=A.x(function(a2,a3){if(a2===1){s.push(a3)
w=t}for(;;)switch(w){case 0:if(r.e||!r.x){w=1
break}r.t(new C.cy4(r))
t=4
q=r.avi()
h=r.w
p=h!=null&&h.length!==0
g=r.y
o=p?g:g+150
h=r.a.c
f=p?"150":A.f(o)
e=x.N
n=A.G(["device_id",h,"topic",q,"history","true","limit",f],e,e)
if(p){h=r.w
h.toString
J.cA(n,"nextToken",h)}m=A.d30("https",y.a,"/default/IoT_QC_Api_Func",n)
w=7
return A.e(A.d4(m,null),$async$T2)
case 7:l=a3
if(l.b===200){h=l
k=B.a0.al(0,A.bC(A.bB(h.e)).al(0,h.w))
d=J.h(k,"records")
j=d==null?[]:d
i=J.c2(j,new C.cy5(),x.e).aZ(0)
if(r.c!=null)r.t(new C.cy6(r,p,i,o,k))}else if(r.c!=null)r.t(new C.cy7(r))
t=2
w=6
break
case 4:t=3
a1=s.pop()
if(r.c!=null)r.t(new C.cy8(r))
w=6
break
case 3:w=2
break
case 6:case 1:return A.u(u,v)
case 2:return A.t(s.at(-1),v)}})
return A.v($async$T2,v)},
I(d){var w,v,u,t,s,r=this,q=null,p=r.a.f,o=p?B.i:B.Z,n=p?B.a7:B.bf,m=p?B.ce:B.i
p=p?B.a7:B.i
w=A.bA(q,q,q,A.ai(B.k0,o,q,q,q),q,q,new C.cyf(d),q,q,q,q,q)
v=A.d("Quality Diagnostics",q,q,q,q,q,A.l(q,q,o,q,q,q,q,q,q,q,q,18,q,q,B.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q)
u=r.a
t=u.d
s=t.length!==0&&!B.d.m(u.e,"(")
u=u.e
if(s){if(B.d.m(t,"#"))t=B.f.ga8(t.split("#"))
t=u+" ("+t+")"
u=t}t=x.p
u=A.L(A.a([v,A.E(A.a([A.d(u,q,q,q,q,q,A.l(q,q,A.r(B.j.S(127.5),o.j()>>>16&255,o.j()>>>8&255,o.j()&255),q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),B.dZ,new A.eE("/admin/devicegraph",q,A.bW(!1,q,!0,D.bT0,q,!0,q,q,q,q,q,q,q,q,q,q,q,new C.cyg(r,d),q,q,q,q,q,q,q),q)],t),B.r,B.k,B.m,0,q,q)],t),B.D,q,B.k,B.m,0,B.y)
u=A.lD(A.a([A.bA(q,q,q,A.ai(B.ei,o,q,q,q),q,q,new C.cyh(r),q,q,q,q,q)],t),q,p,q,0,q,q,new A.eE("/admin",q,w,q),q,q,u,q,q)
if(r.d)p=B.lx
else{p=r.r
if(p!=null)p=A.by(A.d(p,q,q,q,q,q,B.aeO,q,q,q),q,q)
else p=r.f.length===0?D.apW:r.aY5(o,m)}return A.bss(!0,A.iC(u,n,p,q,q,!1,q,q),new C.cyi(d),x.K)},
aY5(d,e){var w,v,u,t,s,r=this,q=null,p=A.ba(x.N)
for(w=r.f,v=w.length,u=0;u<w.length;w.length===v||(0,A.T)(w),++u){t=w[u].e
p.B(0,new A.bS(t,A.y(t).i("bS<1>")))}p.Eq(new C.cxU(),!0)
s=A.N(p,p.$ti.i("ck.E"))
B.f.fS(s)
w=x.p
v=A.a([r.aZI(d,e),B.df,A.d("PARAMETER DIAGNOSTICS",q,q,q,q,q,A.l(q,q,A.r(B.j.S(127.5),d.j()>>>16&255,d.j()>>>8&255,d.j()&255),q,q,q,q,q,q,q,q,12,q,q,B.bT,q,q,!0,q,1.5,q,q,q,q,q,q),q,q,q),B.as,A.dN(new C.cxV(r,s,d,e))],w)
if(r.x)B.f.B(v,A.a([B.fY,A.by(r.e?B.oq:A.dB(D.aOl,D.cbF,r.gb5f(),A.c8(q,q,B.b2,q,q,q,q,q,q,B.i,q,q,B.R5,q,new A.aO(A.n(12),B.G),q,q,q,q,q)),q,q),B.JR],w))
return A.co(A.L(v,B.D,q,B.k,B.m,0,B.y),q,B.O,B.ci,q,q,B.ag)},
aZI(d,e){var w=this,v=null,u=B.f.gT(w.f),t=A.n(16),s=A.ag(A.r(13,d.j()>>>16&255,d.j()>>>8&255,d.j()&255),B.A,1),r=A.a([new A.aZ(0,B.a4,A.r(13,B.u.j()>>>16&255,B.u.j()>>>8&255,B.u.j()&255),B.dq,10)],x.V),q=x.p
return A.B(v,A.L(A.a([A.E(A.a([A.a7(A.L(A.a([D.cb1,B.b_,new A.el(new C.cy3(w,u),v)],q),B.D,v,B.k,B.m,0,B.y),1,v),B.a1,A.L(A.a([D.c9v,B.b_,A.d(u.a,v,v,v,v,v,A.l(v,v,d,v,v,v,v,v,v,v,v,12,v,v,B.a8,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],q),B.hD,v,B.k,B.m,0,B.y)],q),B.r,B.aF,B.m,0,v,v),D.axH,D.c9S,B.ae,A.cE(B.a5,A.a([w.EX("Good",B.cK),w.EX("Suspect",B.ea),w.EX("Erroneous",B.al),w.EX("Corrected",B.b2),w.EX("Inconsistent",D.Oc),w.EX("Missing",D.Ol)],q),B.bx,B.Y,B.a5,10,16)],q),B.D,v,B.k,B.m,0,B.y),B.t,v,v,new A.D(e,v,s,t,r,v,B.z),v,v,v,v,B.at,v,v,v)},
aZe(d,e,f){var w,v,u,t,s,r,q,p,o,n,m=this,l=null,k=m.blH(d),j=m.f,i=A.O(j).i("H<1,tp>")
j=A.N(new A.H(j,new C.cxX(m,d),i),i.i("ax.E"))
i=A.O(j).i("dw<1>")
w=A.N(new A.dw(j,i),i.i("ax.E"))
j=A.n(16)
i=A.ag(A.r(13,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),B.A,1)
v=A.d(m.a6E(d),l,l,l,l,l,A.l(l,l,e,l,l,l,l,l,l,l,l,13,l,l,B.B,l,l,!0,l,l,l,l,l,l,l,l),l,l,l)
u=B.j.S(127.5)
t=A.l(l,l,A.r(u,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),l,l,l,l,l,l,l,l,8,l,l,l,l,l,!0,l,l,l,l,l,l,l,l)
t=A.BR(B.v4,A.b9("HH:mm\ndd MMM",l),B.j8,!0,l,B.eJ,!0,B.e1,0,t,B.zA,B.iL,l,l,B.hP,B.iM,B.k8,B.fB)
s=A.qz(B.v4,l,A.l(l,l,A.r(u,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),l,l,l,l,l,l,l,l,9,l,l,l,l,l,!0,l,l,l,l,l,l,l,l),new A.lP(B.m5,0.7,A.r(13,e.j()>>>16&255,e.j()>>>8&255,e.j()&255)),l,l,B.hP,l,!1,B.fB)
r=A.Yu(!1,m.z,!0,!0,!1,B.hU)
q=A.aCO(B.ds,new C.cxY(m,e),15e3,!0,l,"")
p=A.r(B.j.S(25.5),k.j()>>>16&255,k.j()>>>8&255,k.j()&255)
o=x.x
n=x.k
return A.B(l,A.L(A.a([v,B.ae,A.a7(A.uU(B.i8,l,B.k7,B.az,l,0,t,s,A.a([A.a2f(A.r(u,k.j()>>>16&255,k.j()>>>8&255,k.j()&255),2,p,l,w,new A.e_(B.eD,B.fd,B.bn,A.a([A.r(B.j.S(76.5),k.j()>>>16&255,k.j()>>>8&255,k.j()&255),A.r(13,k.j()>>>16&255,k.j()>>>8&255,k.j()&255)],x.O),l,l),B.d6,l,new C.cxZ(),new C.cy_(),o,n),F.d_N(l,w,B.a5B,l,new C.cy0(),new C.cy1(),new C.cy2(),o,n)],x.i),q,l,r),1,l)],x.p),B.D,l,B.k,B.m,0,B.y),B.t,l,l,new A.D(f,l,i,j,l,l,B.z),l,l,l,l,B.ci,l,l,l)},
EX(d,e){var w=null
return A.E(A.a([A.B(w,w,B.t,w,w,new A.D(e,w,w,w,w,w,B.aX),w,8,w,w,w,w,w,8),B.ad,A.d(d,w,w,w,w,w,E.aeh,w,w,w)],x.p),B.r,B.k,B.J,0,w,w)},
apX(d){d=d.toUpperCase()
if(d==="GOOD")return B.cK
if(d==="SUSPECT")return B.ea
if(d==="ERRONEOUS")return B.al
if(d==="CORRECTED")return B.b2
if(d==="INCONSISTENT")return D.Oc
if(d==="MISSING")return D.Ol
return B.bl},
b5w(d,e){var w,v,u,t,s,r,q="cum",p="wind"
if(d.a===0)return null
if(d.ar(0,e))return d.h(0,e)
w=e.toLowerCase()
for(v=A.y(d).i("dh<1,2>"),u=new A.dh(d,v).gao(0);u.q();){t=u.d
if(t.a.toLowerCase()===w)return t.b}s=this.a6E(e).toLowerCase()
for(u=new A.dh(d,v).gao(0);u.q();){t=u.d
if(this.a6E(t.a).toLowerCase()===s)return t.b}for(v=new A.dh(d,v).gao(0);v.q();){t=v.d
r=t.a.toLowerCase()
if(!A.bf(w,"press",0))u=A.bf(w,"baro",0)
else u=!0
if(u)if(!A.bf(r,"press",0))u=A.bf(r,"baro",0)
else u=!0
else u=!1
if(u)return t.b
u=!1
if(A.bf(w,"temp",0))if(A.bf(r,"temp",0))if(!A.bf(w,q,0))u=!A.bf(r,q,0)
if(u)return t.b
u=!1
if(A.bf(w,"humid",0))if(A.bf(r,"humid",0))if(!A.bf(w,q,0))u=!A.bf(r,q,0)
if(u)return t.b
u=!1
if(A.bf(w,p,0))if(A.bf(w,"speed",0))if(A.bf(r,p,0))u=A.bf(r,"speed",0)
if(u)return t.b
u=!1
if(A.bf(w,p,0))if(A.bf(w,"dir",0))if(A.bf(r,p,0))u=A.bf(r,"dir",0)
if(u)return t.b
if(A.bf(w,"rain",0))u=A.bf(r,"rain",0)
else u=!1
if(u)return t.b}return null},
blH(d){var w=d.toLowerCase()
if(B.d.m(w,"temp"))return B.lC
if(B.d.m(w,"humid"))return B.lE
if(B.d.m(w,"light"))return D.avB
if(B.d.m(w,"rain"))return B.j4
if(B.d.m(w,"press"))return B.Od
if(B.d.m(w,"wind"))return B.P4
if(B.d.m(w,"battery"))return B.OW
if(B.d.m(w,"signal"))return B.w4
if(B.d.m(w,"co2"))return B.vL
if(B.d.m(w,"pm2.5"))return B.w7
if(B.d.m(w,"pm10"))return B.OB
if(B.d.m(w,"aqi"))return B.Di
return B.n_},
a6E(d){var w,v,u
if(D.zK.ar(0,d)){w=D.zK.h(0,d)
w.toString
return w}v=d.toLowerCase()
for(w=D.zK.geO(D.zK),w=w.gao(w);w.q();){u=w.gD(w)
if(u.a.toLowerCase()===v)return u.b}return d}}
C.tp.prototype={}
C.BY.prototype={}
var z=a.updateTypes(["BY(@)","aj(tp,A)","a9(tp,A)","V(mo)","an<~>()","tp(BY)","z(tp,A)"])
C.cyd.prototype={
$0(){return this.a.z=this.b},
$S:0}
C.cyc.prototype={
$0(){var w=this.b
this.a.Q=B.a0.al(0,A.bC(A.bB(w.e)).al(0,w.w))},
$S:0}
C.cya.prototype={
$0(){var w,v,u,t,s=this.a
s.f=J.c2(this.b,new C.cy9(),x.e).aZ(0)
v=this.c
u=J.a2(v)
t=u.h(v,"nextToken")
t=t==null?null:J.o(t)
s.w=t
w=t!=null&&t.length!==0
s.x=J.j(u.h(v,"has_more"),!0)||w||s.f.length>=s.y
s.d=!1},
$S:0}
C.cy9.prototype={
$1(d){return C.cXa(d)},
$S:z+0}
C.cyb.prototype={
$0(){var w=this.a
w.r=J.o(this.b)
w.d=!1},
$S:0}
C.cy4.prototype={
$0(){return this.a.e=!0},
$S:0}
C.cy5.prototype={
$1(d){return C.cXa(d)},
$S:z+0}
C.cy6.prototype={
$0(){var w,v,u,t,s=this,r=s.b,q=s.a,p=s.c
if(r)B.f.B(q.f,p)
else{q.y=s.d
q.f=p}v=s.e
u=J.a2(v)
t=u.h(v,"nextToken")
t=t==null?null:J.o(t)
q.w=t
w=t!=null&&t.length!==0
t=!0
if(!J.j(u.h(v,"has_more"),!0))if(!w){p=p.length
r=r?p>=150:p>=q.y}else r=t
else r=t
q.x=r
q.e=!1},
$S:0}
C.cy7.prototype={
$0(){return this.a.e=!1},
$S:0}
C.cy8.prototype={
$0(){return this.a.e=!1},
$S:0}
C.cyi.prototype={
$2(d,e){var w
if(d)return
w=this.a
if(C.cZD(w))A.aD(w,!1).aP(null)
else A.dG(w,"/admin",null,!0,!1)},
$S:296}
C.cyf.prototype={
$0(){var w=this.a
if(C.cZD(w))A.aD(w,!1).aP(null)
else A.dG(w,"/admin",null,!0,!1)},
$S:0}
C.cyg.prototype={
$0(){var w,v,u,t,s,r="WS/SSMet_0126",q=this.a,p=A.u7(q.a.d)
if(p==null&&B.d.m(q.a.d,r))p="WJ"+B.d.aN(q.a.c,3,"0")
w=q.a.d
v=A.ql(B.d.m(w,r)?w:"0#"+w)
w=this.b
u=A.dd(w,!1,x.R).a
t=u==null?null:B.d.F(u).toLowerCase()
u=t!=null&&A.qm(t)?"/admin/devicegraph":"/devicegraph"
q=p==null?q.a.c:p
s=x.N
A.dG(w,u,A.G(["deviceName",q,"sequentialName",v.a,"backgroundImagePath","assets/backgroundd.jpg"],s,s),!1,!1)},
$S:0}
C.cyh.prototype={
$0(){var w=this.a
w.t(new C.cye(w))
w.K9()},
$S:0}
C.cye.prototype={
$0(){var w=this.a
w.d=!0
w.y=150},
$S:0}
C.cxU.prototype={
$1(d){var w=d.toLowerCase()
return B.d.m(w,"battery")||B.d.m(w,"signal")||B.d.m(w,"firmware")||B.d.m(w,"sd_card")},
$S:3}
C.cxV.prototype={
$2(d,e){var w,v=this,u=e.b
if(u>1200)w=3
else w=u>800?2:1
u=v.b
return A.Cq(null,B.O,new A.wi(w,16,16,1,320),new C.cxT(v.a,u,v.c,v.d),u.length,null,B.dc,!0)},
$S:190}
C.cxT.prototype={
$2(d,e){var w=this
return w.a.aZe(w.b[e],w.c,w.d)},
$S:54}
C.cy3.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=null
try{p=A.b9("yyyy-MM-dd HH:mm:ss",q).hj(this.b.a,!1,!1)}catch(w){}if(!(p!=null&&B.v.bB(new A.aj(Date.now(),0,!1).eY(p).a,36e8)>=2)){v=this.b.b
u=this.a.apX(v)
t=A.r(B.j.S(25.5),u.j()>>>16&255,u.j()>>>8&255,u.j()&255)
s=A.n(8)
r=A.ag(A.r(B.j.S(76.5),u.j()>>>16&255,u.j()>>>8&255,u.j()&255),B.A,1)
return A.B(q,A.d(v.toUpperCase(),q,q,q,q,q,A.l(q,q,u,q,q,q,q,q,q,q,q,11,q,q,B.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),B.t,q,q,new A.D(t,q,r,s,q,q,B.z),q,q,q,q,B.eg,q,q,q)}v=A.r(31,B.al.j()>>>16&255,B.al.j()>>>8&255,B.al.j()&255)
t=A.n(8)
s=A.ag(A.r(89,B.al.j()>>>16&255,B.al.j()>>>8&255,B.al.j()&255),B.A,1)
return A.B(q,A.d("No data since "+A.b9("dd MMM, HH:mm",q).b_(p),q,q,q,q,q,B.Kh,q,q,q),B.t,q,q,new A.D(v,q,s,t,q,q,B.z),q,q,q,q,B.eg,q,q,q)},
$S:17}
C.cxX.prototype={
$1(d){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=null,h=null
try{h=A.b9("yyyy-MM-dd HH:mm:ss",i).hj(d.a,!1,!1)}catch(w){h=new A.aj(Date.now(),0,!1)}v=d.e
u=this.b
t=v.h(0,u)
if(t==null){s=u.toLowerCase()
for(v=new A.dh(v,A.y(v).i("dh<1,2>")).gao(0);v.q();){r=v.d
if(r.a.toLowerCase()===s){t=r.b
break}}}v=t==null?i:J.o(t)
q=A.b8(v==null?"":v)
v=this.a
p=d.c
o=v.b5w(p,u)
if(x.f.b(o)){u=J.a2(o)
n=u.h(o,"flag")
m=n==null?i:J.o(n).toUpperCase()
if(m==null)m="GOOD"
n=u.h(o,"reason")
l=n==null?i:J.o(n)
n=u.h(o,"original_value")
k=n==null?i:J.o(n)
u=u.h(o,"corrected_value")
if(u!=null)J.o(u)}else{m=o!=null?J.o(o).toUpperCase():"GOOD"
k=i
l=k}j=v.apX(m)
v=h
return new C.tp(v,q==null?0:q,j,m,l,p,o,k)},
$S:z+5}
C.cxY.prototype={
$5(d,e,f,g,h){var w,v=null,u="spatial",t=this.a,s=t.a.f?B.ce:B.i,r=A.n(8),q=A.d(A.b9("dd MMM, HH:mm",v).b_(d.a),v,v,v,v,v,B.lh,v,v,v),p=d.b,o=this.b,n=x.p
q=A.a([q,B.b_,A.d("Value: "+B.j.P(p,2),v,v,v,v,v,A.l(v,v,o,v,v,v,v,v,v,v,v,v,v,v,B.B,v,v,!0,v,v,v,v,v,v,v,v),v,v,v),A.d(d.d,v,v,v,v,v,A.l(v,v,d.c,v,v,v,v,v,v,v,v,10,v,v,B.bT,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],n)
w=d.w
if(w!=null&&w.length!==0&&w!==B.j.P(p,2))B.f.B(q,A.a([B.bv,A.d("Original: "+w,v,v,v,v,v,D.bZ6,v,v,v)],n))
p=d.e
w=p==null
if(!w&&p.length!==0)B.f.B(q,A.a([B.bv,A.d("Reason: "+p,v,v,v,v,v,A.l(v,v,A.r(B.j.S(178.5),o.j()>>>16&255,o.j()>>>8&255,o.j()&255),v,v,v,v,v,v,v,v,9,B.fP,v,v,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],n))
if((w?v:B.d.m(p.toLowerCase(),u))===!0&&t.Q!=null){p=A.a([B.aT,D.c9M],n)
n=t.Q
n.toString
n=J.h(n,"total_neighbors_found")
if(n==null)n=0
B.f.B(p,A.oz(n,new C.cxW(t,d,o),!0,x.l))
B.f.B(q,p)}else if(((w?v:B.d.m(p.toLowerCase(),u))===!0||d.f.ar(0,u))&&t.Q==null)B.f.B(q,A.a([B.aT,D.cch],n))
return A.d_S(A.B(v,A.L(q,B.r,v,B.k,B.J,0,B.y),B.t,v,v,new A.D(s,v,v,r,D.bBk,v,B.z),v,v,v,v,B.bw,v,v,v))},
$S:1538}
C.cxW.prototype={
$1(d){var w,v,u,t,s,r,q,p,o,n,m,l=null,k=this.a,j=k.Q
j.toString
w="neighbor_"+(d+1)
v=J.h(j,w+"_raw_id")
if(v==null)v="Unknown"
j=k.Q
j.toString
u=J.h(j,w+"_id")
if(u==null)u=""
k=k.Q
k.toString
t=J.h(k,w+"_dist")
if(t==null)t=0
k=J.a2(u)
if(k.gbt(u)){s=A.u7(u)
r=s!=null?A.eK(s):v}else r=v
j=this.b.r
q=l
if(x.f.b(j))for(w=v!=="Unknown",p=J.a2(j),o=1;o<=10;++o)if(k.gbt(u)&&J.j(p.h(j,"n"+o+"_id"),u)){n=p.h(j,"n"+o+"_val")
if(n!=null)q=typeof n=="number"?B.j.P(n,2):J.o(n)
break}else if(w&&J.j(p.h(j,"n"+o+"_id"),v)){n=p.h(j,"n"+o+"_val")
if(n!=null)q=typeof n=="number"?B.j.P(n,2):J.o(n)
break}m=r+" ("+A.f(t)+" km)"
if(q!=null)m+="  [Val: "+q+"]"
return A.d(m,l,l,l,l,l,A.l(l,l,this.c,l,l,l,l,l,l,l,l,9,l,l,B.a8,l,l,!0,l,l,l,l,l,l,l,l),l,l,l)},
$S:1539}
C.cxZ.prototype={
$2(d,e){return d.a},
$S:z+1}
C.cy_.prototype={
$2(d,e){return d.b},
$S:z+2}
C.cy1.prototype={
$2(d,e){return d.a},
$S:z+1}
C.cy2.prototype={
$2(d,e){return d.b},
$S:z+2}
C.cy0.prototype={
$2(d,e){return d.c},
$S:z+6};(function installTearOffs(){var w=a._instance_1u,v=a._instance_0u
var u
w(u=C.ahy.prototype,"gauu","blI",3)
v(u,"gb5f","T2",4)})();(function inheritance(){var w=a.inherit,v=a.inheritMany
w(C.Ho,A.am)
w(C.ahy,A.ao)
v(A.qa,[C.cyd,C.cyc,C.cya,C.cyb,C.cy4,C.cy6,C.cy7,C.cy8,C.cyf,C.cyg,C.cyh,C.cye])
v(A.lH,[C.cy9,C.cy5,C.cxU,C.cy3,C.cxX,C.cxY,C.cxW])
v(A.ry,[C.cyi,C.cxV,C.cxT,C.cxZ,C.cy_,C.cy1,C.cy2,C.cy0])
v(A.k,[C.tp,C.BY])})()
A.vd(b.typeUniverse,JSON.parse('{"Ho":{"am":[],"m":[]},"ahy":{"ao":["Ho"]}}'))
var y={a:"xj0wfbsjyi.execute-api.us-east-1.amazonaws.com"}
var x=(function rtii(){var w=A.al
return{k:w("aj"),e:w("BY"),V:w("I<aZ>"),i:w("I<jA<tp,aj>>"),O:w("I<z>"),C:w("I<BY>"),p:w("I<m>"),f:w("P<@,@>"),K:w("k"),N:w("c"),R:w("AS"),l:w("m"),x:w("tp"),z:w("@"),H:w("~")}})();(function constants(){var w=a.makeConstList
D.ccj=new A.R("No history found",null,null,null,null,null,null,null,null,null,null)
D.apW=new A.eT(B.a9,null,null,D.ccj,null)
D.Oc=new A.z(1,0.8196078431372549,0.9137254901960784,0.4470588235294118,B.w)
D.Ol=new A.z(1,0.43529411764705883,0.8745098039215686,0.9333333333333333,B.w)
D.avB=new A.z(1,0.788235294117647,0.6313725490196078,0.1568627450980392,B.w)
D.axH=new A.i2(32,null,null,null,null,null,null)
D.aOl=new A.a1(E.So,null,null,null,null,null)
D.amK=new A.aZ(0,B.a4,B.dG,B.M,4)
D.bBk=w([D.amK],x.V)
D.bMj={MaximumTemperature:0,HumidityHourlyComulative:1,AtmPressure:2,atmpressure:3,Pressure:4,pressure:5,AverageTemperature:6,MaximumHumidity:7,MinimumTemperature:8,PressureHourlyComulative:9,LightIntensity:10,RainfallMinutly:11,CurrentTemperature:12,currenttemperature:13,Temperature:14,temperature:15,WindDirection:16,WindSpeed:17,RainfallWeekly:18,RainfallDaily:19,AverageHumidity:20,BatteryVoltage:21,MinimumHumidity:22,CurrentHumidity:23,currenthumidity:24,Humidity:25,humidity:26,RainfallHourly:27,rainfallhourly:28,Rainfall:29,rainfall:30,LuxHourlyComulative:31,TemperatureHourlyComulative:32,SunshineHours:33,PAR:34,UVRadiation:35,SolarRadiation:36,CurrentRelativeHumidity:37,MinimumRelativeHumidity:38,MaximumRelativeHumidity:39,AverageWindSpeed:40,CurrentWindSpeed:41,CurrentWindDirection:42,MaximumWindGustSpeed:43,MaximumWindGustDirection:44,SquallWindSpeed:45,RainfallCumulative:46,Tilt:47,PanelVoltage:48,pm25:49,pm10:50,aqi:51,spatial:52}
D.zK=new A.bw(D.bMj,["Maximum Temperature","Humidity Hourly Comulative","Pressure","Pressure","Pressure","Pressure","Average Temperature","Maximum Humidity","Minimum Temperature","Pressure Hourly Comulative","Light Intensity","Rainfall Minutly","Temperature","Temperature","Temperature","Temperature","Wind Direction","Wind Speed","Rainfall Weekly","Rainfall Daily","Average Humidity","Battery Voltage","Minimum Humidity","Humidity","Humidity","Humidity","Humidity","Rainfall","Rainfall","Rainfall","Rainfall","Lux Hourly Comulative","Temperature Hourly Comulative","Sunshine Hours","PAR","UV Radiation","Solar Radiation","Relative Humidity","Min Humidity","Max Humidity","Avg Wind Speed","Wind Speed","Wind Direction","Max Wind Gust","Max Gust Direction","Squall Wind Speed","Rainfall Cumulative","Tilt","Panel Voltage","PM2.5","PM10","AQI","Spatial Anomaly"],A.al("bw<c,c>"))
D.cbj=new A.R("View Graph",null,B.aeb,null,null,null,null,null,null,null,null)
D.bGk=w([B.U9,B.av,D.cbj],x.p)
D.bT0=new A.e7(B.Y,B.k,B.m,B.r,null,B.y,null,0,D.bGk,null)
D.bZ6=new A.K(!0,B.al,null,null,null,null,9,B.a8,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.Kd=new A.K(!0,B.bl,null,null,null,null,10,B.B,null,1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c9v=new A.R("LAST RECORDED AT",null,D.Kd,null,null,null,null,null,null,null,null)
D.c_b=new A.K(!0,B.b2,null,null,null,null,10,B.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c9M=new A.R("Neighbouring Devices:",null,D.c_b,null,null,null,null,null,null,null,null)
D.c9S=new A.R("STATUS LEGEND",null,D.Kd,null,null,null,null,null,null,null,null)
D.cb1=new A.R("LATEST OVERALL STATUS",null,D.Kd,null,null,null,null,null,null,null,null)
D.cbF=new A.R("Load More Data Points",null,null,null,null,null,null,null,null,null,null)
D.c0j=new A.K(!0,B.bl,null,null,null,null,9,null,B.fP,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cch=new A.R("Fetching neighbors...",null,D.c0j,null,null,null,null,null,null,null,null)})()};
(a=>{a["SKs57lM3uwidsRqr6PTI4kP8SJU="]=a.current})($__dart_deferred_initializers__);