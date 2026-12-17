((a,b)=>{a[b]=a[b]||{}})(self,"$__dart_deferred_initializers__")
$__dart_deferred_initializers__.current=function(a,b,c,$){var J,A,B,F,C={
d_0(d,e,f,g,h){return new C.Hm(d,e,f,h,null)},
cWT(d){var w,v,u,t,s,r=J.a1(d),q=r.h(d,"timestamp")
q=q==null?null:J.o(q)
if(q==null)q=""
w=r.h(d,"overall_flag")
w=w==null?null:J.o(w)
if(w==null)w="UNKNOWN"
v=r.h(d,"flagged_fields")
if(v==null){v=x.z
v=A.J(v,v)}u=x.N
t=x.z
v=A.du(v,u,t)
s=A.js(r.h(d,"interval_min"))
if(s!=null)B.j.bi(s)
r=r.h(d,"raw_snapshot")
return new C.BX(q,w,v,A.du(r==null?A.J(t,t):r,u,t))},
Hm:function Hm(d,e,f,g,h){var _=this
_.c=d
_.d=e
_.e=f
_.f=g
_.a=h},
ahv:function ahv(d){var _=this
_.d=!0
_.e=!1
_.f=d
_.w=_.r=null
_.x=!1
_.y=150
_.z=!1
_.c=_.a=_.Q=null},
cxV:function cxV(d,e){this.a=d
this.b=e},
cxU:function cxU(d,e){this.a=d
this.b=e},
cxS:function cxS(d,e,f){this.a=d
this.b=e
this.c=f},
cxR:function cxR(){},
cxT:function cxT(d,e){this.a=d
this.b=e},
cxM:function cxM(d){this.a=d},
cxN:function cxN(){},
cxO:function cxO(d,e,f,g,h){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h},
cxP:function cxP(d){this.a=d},
cxQ:function cxQ(d){this.a=d},
cy_:function cy_(d){this.a=d},
cxX:function cxX(d){this.a=d},
cxY:function cxY(d,e){this.a=d
this.b=e},
cxZ:function cxZ(d){this.a=d},
cxW:function cxW(d){this.a=d},
cxB:function cxB(){},
cxC:function cxC(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cxA:function cxA(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.d=g},
cxL:function cxL(d,e){this.a=d
this.b=e},
cxE:function cxE(d,e){this.a=d
this.b=e},
cxF:function cxF(d,e){this.a=d
this.b=e},
cxD:function cxD(d,e,f){this.a=d
this.b=e
this.c=f},
cxG:function cxG(){},
cxH:function cxH(){},
cxJ:function cxJ(){},
cxK:function cxK(){},
cxI:function cxI(){},
tn:function tn(d,e,f,g,h,i,j,k){var _=this
_.a=d
_.b=e
_.c=f
_.d=g
_.e=h
_.f=i
_.r=j
_.w=k},
BX:function BX(d,e,f,g){var _=this
_.a=d
_.b=e
_.c=f
_.e=g},
cZl(d){var w=A.cPQ(d)
return w!=null&&w.Ml()}},D,E
J=c[1]
A=c[0]
B=c[2]
F=c[13]
C=a.updateHolder(c[10],C)
D=c[41]
E=c[42]
C.Hm.prototype={
aa(){return new C.ahv(A.a([],x.C))}}
C.ahv.prototype={
aB(){var w,v=this
v.aL()
w=$.fH.iv$
w===$&&A.b()
w.M_(v.gaul())
v.K6()
v.T2()},
p(){var w=$.fH.iv$
w===$&&A.b()
w.Pi(this.gaul())
this.aF()},
blv(d){var w,v,u=this,t=$.fH.iv$
t===$&&A.b()
t=t.a
w=A.y(t).i("bq<2>")
v=new A.bq(t,w).m(0,B.fU)||new A.bq(t,w).m(0,B.hg)
if(u.z!==v)if(u.c!=null)u.t(new C.cxV(u,v))
return!1},
T2(){var w=0,v=A.w(x.H),u=1,t=[],s=this,r,q,p,o,n,m,l,k
var $async$T2=A.x(function(d,e){if(d===1){t.push(e)
w=u}for(;;)switch(w){case 0:u=3
r=null
n=s.a
m=n.d
if(B.d.m(m,"#"))r=m
else r=n.c+"#"+m
q=A.bg("https://sqg9bdaim9.execute-api.us-east-1.amazonaws.com/default/getSpatialNeighbours?deviceId_topic="+A.fp(2,r,B.aR,!1),0,null)
w=6
return A.d(A.d9(q,null),$async$T2)
case 6:p=e
if(p.b===200){if(s.c!=null)s.t(new C.cxU(s,p))}else A.d1().$1("Failed to fetch neighbors: "+p.b)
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
return A.v($async$T2,v)},
av8(){var w="WS/Kerala/WS_",v="WS/Kerala/",u="WS/Kerala/WS",t=B.f.ga8(this.a.d.split("#"))
if(B.d.m(t,w))t=B.d.hB(t,w,v)
else if(B.d.m(t,u))t=B.d.hB(t,u,v)
return t},
K6(){var w=0,v=A.w(x.H),u=1,t=[],s=this,r,q,p,o,n,m,l,k,j,i
var $async$K6=A.x(function(d,e){if(d===1){t.push(e)
w=u}for(;;)switch(w){case 0:u=3
r=s.av8()
q=A.d2J("https",y.a,"/default/IoT_QC_Api_Func",A.G(["device_id",s.a.c,"topic",r,"history","true","limit",""+s.y],x.N,x.z))
w=6
return A.d(A.d9(q,null),$async$K6)
case 6:p=e
if(p.b===200){l=p
o=B.a0.am(0,A.bD(A.bC(l.e)).am(0,l.w))
k=J.i(o,"records")
n=k==null?[]:k
if(s.c!=null)s.t(new C.cxS(s,n,o))}else{l=A.ce("Failed to load records (Status: "+p.b+")")
throw A.h(l)}u=1
w=5
break
case 3:u=2
i=t.pop()
m=A.W(i)
if(s.c!=null)s.t(new C.cxT(s,m))
w=5
break
case 2:w=1
break
case 5:return A.u(null,v)
case 1:return A.t(t.at(-1),v)}})
return A.v($async$K6,v)},
SZ(){var w=0,v=A.w(x.H),u,t=2,s=[],r=this,q,p,o,n,m,l,k,j,i,h,g,f,e,d,a0,a1
var $async$SZ=A.x(function(a2,a3){if(a2===1){s.push(a3)
w=t}for(;;)switch(w){case 0:if(r.e||!r.x){w=1
break}r.t(new C.cxM(r))
t=4
q=r.av8()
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
J.cA(n,"nextToken",h)}m=A.d2J("https",y.a,"/default/IoT_QC_Api_Func",n)
w=7
return A.d(A.d9(m,null),$async$SZ)
case 7:l=a3
if(l.b===200){h=l
k=B.a0.am(0,A.bD(A.bC(h.e)).am(0,h.w))
d=J.i(k,"records")
j=d==null?[]:d
i=J.c2(j,new C.cxN(),x.e).aZ(0)
if(r.c!=null)r.t(new C.cxO(r,p,i,o,k))}else if(r.c!=null)r.t(new C.cxP(r))
t=2
w=6
break
case 4:t=3
a1=s.pop()
if(r.c!=null)r.t(new C.cxQ(r))
w=6
break
case 3:w=2
break
case 6:case 1:return A.u(u,v)
case 2:return A.t(s.at(-1),v)}})
return A.v($async$SZ,v)},
I(d){var w,v,u,t,s,r=this,q=null,p=r.a.f,o=p?B.i:B.Z,n=p?B.a7:B.bi,m=p?B.ch:B.i
p=p?B.a7:B.i
w=A.bB(q,q,q,A.ai(B.jV,o,q,q,q),q,q,new C.cxX(d),q,q,q,q,q)
v=A.e("Quality Diagnostics",q,q,q,q,q,A.l(q,q,o,q,q,q,q,q,q,q,q,18,q,q,B.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q)
u=r.a
t=u.d
s=t.length!==0&&!B.d.m(u.e,"(")
u=u.e
if(s){if(B.d.m(t,"#"))t=B.f.ga8(t.split("#"))
t=u+" ("+t+")"
u=t}t=x.p
u=A.L(A.a([v,A.E(A.a([A.e(u,q,q,q,q,q,A.l(q,q,A.r(B.j.S(127.5),o.j()>>>16&255,o.j()>>>8&255,o.j()&255),q,q,q,q,q,q,q,q,12,q,q,q,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),B.dZ,new A.eE("/admin/devicegraph",q,A.bW(!1,q,!0,D.bSB,q,!0,q,q,q,q,q,q,q,q,q,q,q,new C.cxY(r,d),q,q,q,q,q,q,q),q)],t),B.r,B.k,B.n,0,q,q)],t),B.D,q,B.k,B.n,0,B.y)
u=A.lC(A.a([A.bB(q,q,q,A.ai(B.eA,o,q,q,q),q,q,new C.cxZ(r),q,q,q,q,q)],t),q,p,q,0,q,q,new A.eE("/admin",q,w,q),q,q,u,q,q)
if(r.d)p=B.lv
else{p=r.r
if(p!=null)p=A.by(A.e(p,q,q,q,q,q,B.aeE,q,q,q),q,q)
else p=r.f.length===0?D.apM:r.aXU(o,m)}return A.bsm(!0,A.iJ(u,n,p,q,q,!1,q,q),new C.cy_(d),x.K)},
aXU(d,e){var w,v,u,t,s,r=this,q=null,p=A.b8(x.N)
for(w=r.f,v=w.length,u=0;u<w.length;w.length===v||(0,A.T)(w),++u){t=w[u].e
p.B(0,new A.bS(t,A.y(t).i("bS<1>")))}p.Eo(new C.cxB(),!0)
s=A.N(p,p.$ti.i("ck.E"))
B.f.fS(s)
w=x.p
v=A.a([r.aZv(d,e),B.dd,A.e("PARAMETER DIAGNOSTICS",q,q,q,q,q,A.l(q,q,A.r(B.j.S(127.5),d.j()>>>16&255,d.j()>>>8&255,d.j()&255),q,q,q,q,q,q,q,q,12,q,q,B.bT,q,q,!0,q,1.5,q,q,q,q,q,q),q,q,q),B.as,A.dN(new C.cxC(r,s,d,e))],w)
if(r.x)B.f.B(v,A.a([B.fY,A.by(r.e?B.ol:A.dK(D.aO4,D.cb_,r.gb51(),A.c9(q,q,B.b2,q,q,q,q,q,q,B.i,q,q,B.R0,q,new A.aO(A.n(12),B.G),q,q,q,q,q)),q,q),B.JP],w))
return A.co(A.L(v,B.D,q,B.k,B.n,0,B.y),q,B.O,B.cm,q,q,B.ag)},
aZv(d,e){var w=this,v=null,u=B.f.gT(w.f),t=A.n(16),s=A.ah(A.r(13,d.j()>>>16&255,d.j()>>>8&255,d.j()&255),B.A,1),r=A.a([new A.aZ(0,B.a4,A.r(13,B.u.j()>>>16&255,B.u.j()>>>8&255,B.u.j()&255),B.dp,10)],x.V),q=x.p
return A.B(v,A.L(A.a([A.E(A.a([A.a7(A.L(A.a([D.cam,B.b_,new A.el(new C.cxL(w,u),v)],q),B.D,v,B.k,B.n,0,B.y),1,v),B.a1,A.L(A.a([D.c8S,B.b_,A.e(u.a,v,v,v,v,v,A.l(v,v,d,v,v,v,v,v,v,v,v,12,v,v,B.a8,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],q),B.hB,v,B.k,B.n,0,B.y)],q),B.r,B.aG,B.n,0,v,v),D.axq,D.c9d,B.ae,A.cH(B.a5,A.a([w.EV("Good",B.cJ),w.EV("Suspect",B.e8),w.EV("Erroneous",B.al),w.EV("Corrected",B.b2),w.EV("Inconsistent",D.Oa),w.EV("Missing",D.Oj)],q),B.bx,B.Y,B.a5,10,16)],q),B.D,v,B.k,B.n,0,B.y),B.t,v,v,new A.D(e,v,s,t,r,v,B.z),v,v,v,v,B.aw,v,v,v)},
aZ2(d,e,f){var w,v,u,t,s,r,q,p,o,n,m=this,l=null,k=m.blu(d),j=m.f,i=A.O(j).i("H<1,tn>")
j=A.N(new A.H(j,new C.cxE(m,d),i),i.i("aw.E"))
i=A.O(j).i("dw<1>")
w=A.N(new A.dw(j,i),i.i("aw.E"))
j=A.n(16)
i=A.ah(A.r(13,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),B.A,1)
v=A.e(m.a6x(d),l,l,l,l,l,A.l(l,l,e,l,l,l,l,l,l,l,l,13,l,l,B.B,l,l,!0,l,l,l,l,l,l,l,l),l,l,l)
u=B.j.S(127.5)
t=A.l(l,l,A.r(u,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),l,l,l,l,l,l,l,l,8,l,l,l,l,l,!0,l,l,l,l,l,l,l,l)
t=A.BQ(B.v2,A.bb("HH:mm\ndd MMM",l),B.j7,!0,l,B.eJ,!0,B.e1,0,t,B.zv,B.iL,l,l,B.hN,B.iM,B.k2,B.fB)
s=A.qw(B.v2,l,A.l(l,l,A.r(u,e.j()>>>16&255,e.j()>>>8&255,e.j()&255),l,l,l,l,l,l,l,l,9,l,l,l,l,l,!0,l,l,l,l,l,l,l,l),new A.lN(B.m4,0.7,A.r(13,e.j()>>>16&255,e.j()>>>8&255,e.j()&255)),l,l,B.hN,l,!1,B.fB)
r=A.Yt(!1,m.z,!0,!0,!1,B.hR)
q=A.aCK(B.dr,new C.cxF(m,e),15e3,!0,l,"")
p=A.r(B.j.S(25.5),k.j()>>>16&255,k.j()>>>8&255,k.j()&255)
o=x.x
n=x.k
return A.B(l,A.L(A.a([v,B.ae,A.a7(A.uR(B.i6,l,B.k1,B.az,l,0,t,s,A.a([A.a2e(A.r(u,k.j()>>>16&255,k.j()>>>8&255,k.j()&255),2,p,l,w,new A.e3(B.eD,B.fc,B.bp,A.a([A.r(B.j.S(76.5),k.j()>>>16&255,k.j()>>>8&255,k.j()&255),A.r(13,k.j()>>>16&255,k.j()>>>8&255,k.j()&255)],x.O),l,l),B.d6,l,new C.cxG(),new C.cxH(),o,n),F.d_v(l,w,B.a5s,l,new C.cxI(),new C.cxJ(),new C.cxK(),o,n)],x.i),q,l,r),1,l)],x.p),B.D,l,B.k,B.n,0,B.y),B.t,l,l,new A.D(f,l,i,j,l,l,B.z),l,l,l,l,B.cm,l,l,l)},
EV(d,e){var w=null
return A.E(A.a([A.B(w,w,B.t,w,w,new A.D(e,w,w,w,w,w,B.aV),w,8,w,w,w,w,w,8),B.ad,A.e(d,w,w,w,w,w,E.ae8,w,w,w)],x.p),B.r,B.k,B.J,0,w,w)},
apN(d){d=d.toUpperCase()
if(d==="GOOD")return B.cJ
if(d==="SUSPECT")return B.e8
if(d==="ERRONEOUS")return B.al
if(d==="CORRECTED")return B.b2
if(d==="INCONSISTENT")return D.Oa
if(d==="MISSING")return D.Oj
return B.bk},
b5i(d,e){var w,v,u,t,s,r,q="cum",p="wind"
if(d.a===0)return null
if(d.ar(0,e))return d.h(0,e)
w=e.toLowerCase()
for(v=A.y(d).i("dh<1,2>"),u=new A.dh(d,v).gao(0);u.q();){t=u.d
if(t.a.toLowerCase()===w)return t.b}s=this.a6x(e).toLowerCase()
for(u=new A.dh(d,v).gao(0);u.q();){t=u.d
if(this.a6x(t.a).toLowerCase()===s)return t.b}for(v=new A.dh(d,v).gao(0);v.q();){t=v.d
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
blu(d){var w=d.toLowerCase()
if(B.d.m(w,"temp"))return B.lA
if(B.d.m(w,"humid"))return B.lC
if(B.d.m(w,"light"))return D.avk
if(B.d.m(w,"rain"))return B.j4
if(B.d.m(w,"press"))return B.Ob
if(B.d.m(w,"wind"))return B.P2
if(B.d.m(w,"battery"))return B.OU
if(B.d.m(w,"signal"))return B.w1
if(B.d.m(w,"co2"))return B.vI
if(B.d.m(w,"pm2.5"))return B.w4
if(B.d.m(w,"pm10"))return B.Oz
if(B.d.m(w,"aqi"))return B.Dc
return B.mX},
a6x(d){var w,v,u
if(D.zF.ar(0,d)){w=D.zF.h(0,d)
w.toString
return w}v=d.toLowerCase()
for(w=D.zF.geO(D.zF),w=w.gao(w);w.q();){u=w.gD(w)
if(u.a.toLowerCase()===v)return u.b}return d}}
C.tn.prototype={}
C.BX.prototype={}
var z=a.updateTypes(["BX(@)","aj(tn,A)","a9(tn,A)","V(mo)","an<~>()","tn(BX)","z(tn,A)"])
C.cxV.prototype={
$0(){return this.a.z=this.b},
$S:0}
C.cxU.prototype={
$0(){var w=this.b
this.a.Q=B.a0.am(0,A.bD(A.bC(w.e)).am(0,w.w))},
$S:0}
C.cxS.prototype={
$0(){var w,v,u,t,s=this.a
s.f=J.c2(this.b,new C.cxR(),x.e).aZ(0)
v=this.c
u=J.a1(v)
t=u.h(v,"nextToken")
t=t==null?null:J.o(t)
s.w=t
w=t!=null&&t.length!==0
s.x=J.j(u.h(v,"has_more"),!0)||w||s.f.length>=s.y
s.d=!1},
$S:0}
C.cxR.prototype={
$1(d){return C.cWT(d)},
$S:z+0}
C.cxT.prototype={
$0(){var w=this.a
w.r=J.o(this.b)
w.d=!1},
$S:0}
C.cxM.prototype={
$0(){return this.a.e=!0},
$S:0}
C.cxN.prototype={
$1(d){return C.cWT(d)},
$S:z+0}
C.cxO.prototype={
$0(){var w,v,u,t,s=this,r=s.b,q=s.a,p=s.c
if(r)B.f.B(q.f,p)
else{q.y=s.d
q.f=p}v=s.e
u=J.a1(v)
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
C.cxP.prototype={
$0(){return this.a.e=!1},
$S:0}
C.cxQ.prototype={
$0(){return this.a.e=!1},
$S:0}
C.cy_.prototype={
$2(d,e){var w
if(d)return
w=this.a
if(C.cZl(w))A.aF(w,!1).aR(null)
else A.dF(w,"/admin",null,!0,!1)},
$S:280}
C.cxX.prototype={
$0(){var w=this.a
if(C.cZl(w))A.aF(w,!1).aR(null)
else A.dF(w,"/admin",null,!0,!1)},
$S:0}
C.cxY.prototype={
$0(){var w,v,u,t,s,r="WS/SSMet_0126",q=this.a,p=A.u4(q.a.d)
if(p==null&&B.d.m(q.a.d,r))p="WJ"+B.d.aM(q.a.c,3,"0")
w=q.a.d
v=A.qi(B.d.m(w,r)?w:"0#"+w)
w=this.b
u=A.dd(w,!1,x.R).a
t=u==null?null:B.d.F(u).toLowerCase()
u=t!=null&&A.qj(t)?"/admin/devicegraph":"/devicegraph"
q=p==null?q.a.c:p
s=x.N
A.dF(w,u,A.G(["deviceName",q,"sequentialName",v.a,"backgroundImagePath","assets/backgroundd.jpg"],s,s),!1,!1)},
$S:0}
C.cxZ.prototype={
$0(){var w=this.a
w.t(new C.cxW(w))
w.K6()},
$S:0}
C.cxW.prototype={
$0(){var w=this.a
w.d=!0
w.y=150},
$S:0}
C.cxB.prototype={
$1(d){var w=d.toLowerCase()
return B.d.m(w,"battery")||B.d.m(w,"signal")||B.d.m(w,"firmware")||B.d.m(w,"sd_card")},
$S:3}
C.cxC.prototype={
$2(d,e){var w,v=this,u=e.b
if(u>1200)w=3
else w=u>800?2:1
u=v.b
return A.Cp(null,B.O,new A.wg(w,16,16,1,320),new C.cxA(v.a,u,v.c,v.d),u.length,null,B.dn,!0)},
$S:190}
C.cxA.prototype={
$2(d,e){var w=this
return w.a.aZ2(w.b[e],w.c,w.d)},
$S:56}
C.cxL.prototype={
$1(d){var w,v,u,t,s,r,q=null,p=null
try{p=A.bb("yyyy-MM-dd HH:mm:ss",q).hj(this.b.a,!1,!1)}catch(w){}if(!(p!=null&&B.v.bB(new A.aj(Date.now(),0,!1).eY(p).a,36e8)>=2)){v=this.b.b
u=this.a.apN(v)
t=A.r(B.j.S(25.5),u.j()>>>16&255,u.j()>>>8&255,u.j()&255)
s=A.n(8)
r=A.ah(A.r(B.j.S(76.5),u.j()>>>16&255,u.j()>>>8&255,u.j()&255),B.A,1)
return A.B(q,A.e(v.toUpperCase(),q,q,q,q,q,A.l(q,q,u,q,q,q,q,q,q,q,q,11,q,q,B.B,q,q,!0,q,q,q,q,q,q,q,q),q,q,q),B.t,q,q,new A.D(t,q,r,s,q,q,B.z),q,q,q,q,B.ef,q,q,q)}v=A.r(31,B.al.j()>>>16&255,B.al.j()>>>8&255,B.al.j()&255)
t=A.n(8)
s=A.ah(A.r(89,B.al.j()>>>16&255,B.al.j()>>>8&255,B.al.j()&255),B.A,1)
return A.B(q,A.e("No data since "+A.bb("dd MMM, HH:mm",q).b1(p),q,q,q,q,q,B.Kf,q,q,q),B.t,q,q,new A.D(v,q,s,t,q,q,B.z),q,q,q,q,B.ef,q,q,q)},
$S:17}
C.cxE.prototype={
$1(d){var w,v,u,t,s,r,q,p,o,n,m,l,k,j,i=null,h=null
try{h=A.bb("yyyy-MM-dd HH:mm:ss",i).hj(d.a,!1,!1)}catch(w){h=new A.aj(Date.now(),0,!1)}v=d.e
u=this.b
t=v.h(0,u)
if(t==null){s=u.toLowerCase()
for(v=new A.dh(v,A.y(v).i("dh<1,2>")).gao(0);v.q();){r=v.d
if(r.a.toLowerCase()===s){t=r.b
break}}}v=t==null?i:J.o(t)
q=A.b9(v==null?"":v)
v=this.a
p=d.c
o=v.b5i(p,u)
if(x.f.b(o)){u=J.a1(o)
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
l=k}j=v.apN(m)
v=h
return new C.tn(v,q==null?0:q,j,m,l,p,o,k)},
$S:z+5}
C.cxF.prototype={
$5(d,e,f,g,h){var w,v=null,u="spatial",t=this.a,s=t.a.f?B.ch:B.i,r=A.n(8),q=A.e(A.bb("dd MMM, HH:mm",v).b1(d.a),v,v,v,v,v,B.lc,v,v,v),p=d.b,o=this.b,n=x.p
q=A.a([q,B.b_,A.e("Value: "+B.j.P(p,2),v,v,v,v,v,A.l(v,v,o,v,v,v,v,v,v,v,v,v,v,v,B.B,v,v,!0,v,v,v,v,v,v,v,v),v,v,v),A.e(d.d,v,v,v,v,v,A.l(v,v,d.c,v,v,v,v,v,v,v,v,10,v,v,B.bT,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],n)
w=d.w
if(w!=null&&w.length!==0&&w!==B.j.P(p,2))B.f.B(q,A.a([B.bv,A.e("Original: "+w,v,v,v,v,v,D.bYG,v,v,v)],n))
p=d.e
w=p==null
if(!w&&p.length!==0)B.f.B(q,A.a([B.bv,A.e("Reason: "+p,v,v,v,v,v,A.l(v,v,A.r(B.j.S(178.5),o.j()>>>16&255,o.j()>>>8&255,o.j()&255),v,v,v,v,v,v,v,v,9,B.fP,v,v,v,v,!0,v,v,v,v,v,v,v,v),v,v,v)],n))
if((w?v:B.d.m(p.toLowerCase(),u))===!0&&t.Q!=null){p=A.a([B.aZ,D.c97],n)
n=t.Q
n.toString
n=J.i(n,"total_neighbors_found")
if(n==null)n=0
B.f.B(p,A.oz(n,new C.cxD(t,d,o),!0,x.l))
B.f.B(q,p)}else if(((w?v:B.d.m(p.toLowerCase(),u))===!0||d.f.ar(0,u))&&t.Q==null)B.f.B(q,A.a([B.aZ,D.cbC],n))
return A.d_A(A.B(v,A.L(q,B.r,v,B.k,B.J,0,B.y),B.t,v,v,new A.D(s,v,v,r,D.bAX,v,B.z),v,v,v,v,B.bw,v,v,v))},
$S:1537}
C.cxD.prototype={
$1(d){var w,v,u,t,s,r,q,p,o,n,m,l=null,k=this.a,j=k.Q
j.toString
w="neighbor_"+(d+1)
v=J.i(j,w+"_raw_id")
if(v==null)v="Unknown"
j=k.Q
j.toString
u=J.i(j,w+"_id")
if(u==null)u=""
k=k.Q
k.toString
t=J.i(k,w+"_dist")
if(t==null)t=0
k=J.a1(u)
if(k.gbt(u)){s=A.u4(u)
r=s!=null?A.eK(s):v}else r=v
j=this.b.r
q=l
if(x.f.b(j))for(w=v!=="Unknown",p=J.a1(j),o=1;o<=10;++o)if(k.gbt(u)&&J.j(p.h(j,"n"+o+"_id"),u)){n=p.h(j,"n"+o+"_val")
if(n!=null)q=typeof n=="number"?B.j.P(n,2):J.o(n)
break}else if(w&&J.j(p.h(j,"n"+o+"_id"),v)){n=p.h(j,"n"+o+"_val")
if(n!=null)q=typeof n=="number"?B.j.P(n,2):J.o(n)
break}m=r+" ("+A.f(t)+" km)"
if(q!=null)m+="  [Val: "+q+"]"
return A.e(m,l,l,l,l,l,A.l(l,l,this.c,l,l,l,l,l,l,l,l,9,l,l,B.a8,l,l,!0,l,l,l,l,l,l,l,l),l,l,l)},
$S:1538}
C.cxG.prototype={
$2(d,e){return d.a},
$S:z+1}
C.cxH.prototype={
$2(d,e){return d.b},
$S:z+2}
C.cxJ.prototype={
$2(d,e){return d.a},
$S:z+1}
C.cxK.prototype={
$2(d,e){return d.b},
$S:z+2}
C.cxI.prototype={
$2(d,e){return d.c},
$S:z+6};(function installTearOffs(){var w=a._instance_1u,v=a._instance_0u
var u
w(u=C.ahv.prototype,"gaul","blv",3)
v(u,"gb51","SZ",4)})();(function inheritance(){var w=a.inherit,v=a.inheritMany
w(C.Hm,A.al)
w(C.ahv,A.ao)
v(A.rw,[C.cxV,C.cxU,C.cxS,C.cxT,C.cxM,C.cxO,C.cxP,C.cxQ,C.cxX,C.cxY,C.cxZ,C.cxW])
v(A.m6,[C.cxR,C.cxN,C.cxB,C.cxL,C.cxE,C.cxF,C.cxD])
v(A.tP,[C.cy_,C.cxC,C.cxA,C.cxG,C.cxH,C.cxJ,C.cxK,C.cxI])
v(A.k,[C.tn,C.BX])})()
A.wW(b.typeUniverse,JSON.parse('{"Hm":{"al":[],"m":[]},"ahv":{"ao":["Hm"]}}'))
var y={a:"xj0wfbsjyi.execute-api.us-east-1.amazonaws.com"}
var x=(function rtii(){var w=A.am
return{k:w("aj"),e:w("BX"),V:w("I<aZ>"),i:w("I<jz<tn,aj>>"),O:w("I<z>"),C:w("I<BX>"),p:w("I<m>"),f:w("P<@,@>"),K:w("k"),N:w("c"),R:w("AQ"),l:w("m"),x:w("tn"),z:w("@"),H:w("~")}})();(function constants(){var w=a.makeConstList
D.cbE=new A.R("No history found",null,null,null,null,null,null,null,null,null,null)
D.apM=new A.eX(B.a9,null,null,D.cbE,null)
D.Oa=new A.z(1,0.8196078431372549,0.9137254901960784,0.4470588235294118,B.x)
D.Oj=new A.z(1,0.43529411764705883,0.8745098039215686,0.9333333333333333,B.x)
D.avk=new A.z(1,0.788235294117647,0.6313725490196078,0.1568627450980392,B.x)
D.axq=new A.i1(32,null,null,null,null,null,null)
D.aO4=new A.a4(E.Sj,null,null,null,null,null)
D.amA=new A.aZ(0,B.a4,B.dG,B.M,4)
D.bAX=w([D.amA],x.V)
D.bLU={MaximumTemperature:0,HumidityHourlyComulative:1,AtmPressure:2,atmpressure:3,Pressure:4,pressure:5,AverageTemperature:6,MaximumHumidity:7,MinimumTemperature:8,PressureHourlyComulative:9,LightIntensity:10,RainfallMinutly:11,CurrentTemperature:12,currenttemperature:13,Temperature:14,temperature:15,WindDirection:16,WindSpeed:17,RainfallWeekly:18,RainfallDaily:19,AverageHumidity:20,BatteryVoltage:21,MinimumHumidity:22,CurrentHumidity:23,currenthumidity:24,Humidity:25,humidity:26,RainfallHourly:27,rainfallhourly:28,Rainfall:29,rainfall:30,LuxHourlyComulative:31,TemperatureHourlyComulative:32,SunshineHours:33,PAR:34,UVRadiation:35,SolarRadiation:36,CurrentRelativeHumidity:37,MinimumRelativeHumidity:38,MaximumRelativeHumidity:39,AverageWindSpeed:40,CurrentWindSpeed:41,CurrentWindDirection:42,MaximumWindGustSpeed:43,MaximumWindGustDirection:44,SquallWindSpeed:45,RainfallCumulative:46,Tilt:47,PanelVoltage:48,pm25:49,pm10:50,aqi:51,spatial:52}
D.zF=new A.bw(D.bLU,["Maximum Temperature","Humidity Hourly Comulative","Pressure","Pressure","Pressure","Pressure","Average Temperature","Maximum Humidity","Minimum Temperature","Pressure Hourly Comulative","Light Intensity","Rainfall Minutly","Temperature","Temperature","Temperature","Temperature","Wind Direction","Wind Speed","Rainfall Weekly","Rainfall Daily","Average Humidity","Battery Voltage","Minimum Humidity","Humidity","Humidity","Humidity","Humidity","Rainfall","Rainfall","Rainfall","Rainfall","Lux Hourly Comulative","Temperature Hourly Comulative","Sunshine Hours","PAR","UV Radiation","Solar Radiation","Relative Humidity","Min Humidity","Max Humidity","Avg Wind Speed","Wind Speed","Wind Direction","Max Wind Gust","Max Gust Direction","Squall Wind Speed","Rainfall Cumulative","Tilt","Panel Voltage","PM2.5","PM10","AQI","Spatial Anomaly"],A.am("bw<c,c>"))
D.caE=new A.R("View Graph",null,B.ae2,null,null,null,null,null,null,null,null)
D.bFW=w([B.U0,B.au,D.caE],x.p)
D.bSB=new A.ea(B.Y,B.k,B.n,B.r,null,B.y,null,0,D.bFW,null)
D.bYG=new A.K(!0,B.al,null,null,null,null,9,B.a8,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.Kb=new A.K(!0,B.bk,null,null,null,null,10,B.B,null,1,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c8S=new A.R("LAST RECORDED AT",null,D.Kb,null,null,null,null,null,null,null,null)
D.bZK=new A.K(!0,B.b2,null,null,null,null,10,B.B,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.c97=new A.R("Neighbouring Devices:",null,D.bZK,null,null,null,null,null,null,null,null)
D.c9d=new A.R("STATUS LEGEND",null,D.Kb,null,null,null,null,null,null,null,null)
D.cam=new A.R("LATEST OVERALL STATUS",null,D.Kb,null,null,null,null,null,null,null,null)
D.cb_=new A.R("Load More Data Points",null,null,null,null,null,null,null,null,null,null)
D.c_S=new A.K(!0,B.bk,null,null,null,null,9,null,B.fP,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null,null)
D.cbC=new A.R("Fetching neighbors...",null,D.c_S,null,null,null,null,null,null,null,null)})()};
(a=>{a["Z5ILBdieNzFMuZor5T5//e7qmRE="]=a.current})($__dart_deferred_initializers__);