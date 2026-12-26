import math, os
OUT=os.path.dirname(os.path.abspath(__file__))
FONT='font-family="PingFang SC, Noto Sans CJK SC, Microsoft YaHei, sans-serif"'
def svg(name,w,h,body):
    open(os.path.join(OUT,name),"w").write(f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" {FONT}>\n<rect width="{w}" height="{h}" fill="white"/>\n{body}\n</svg>\n')
def isprime(n):
    if n<2: return False
    return all(n%p for p in range(2,int(n**.5)+1))
def Omega(n):
    c=0;p=2
    while p*p<=n:
        while n%p==0: n//=p;c+=1
        p+=1
    return c+(1 if n>1 else 0)
def T(x,y,s,size=14,anchor="start",fill="#222",weight="normal"):
    s=s.replace("−","-").replace("⋮","……").replace("&","&amp;").replace("<","&lt;").replace(">","&gt;")
    return f'<text x="{x}" y="{y}" font-size="{size}" text-anchor="{anchor}" fill="{fill}" font-weight="{weight}">{s}</text>\n'

# ---------- fig1: cover tower ----------
b=""
cx=170
def ring(y,k,label,col):
    s=""
    for i in range(k):
        dy=i*7
        s+=f'<ellipse cx="{cx}" cy="{y-dy}" rx="110" ry="18" fill="none" stroke="{col}" stroke-width="2"/>\n'
    s+=T(cx+130,y-3*(k-1)-0,label,13)
    return s
b+=T(20,30,"图 1　圆的覆盖塔：不先定义整数，整数和素数自己冒出来",16,weight="bold")
b+=ring(400,1,"底层：一个圆（不需要数）","#333")
b+=ring(320,2,"绕 2 圈盖住它（不可分解 → “素数” 2）","#c0392b")
b+=ring(240,3,"绕 3 圈盖住它（不可分解 → “素数” 3）","#c0392b")
b+=ring(160,6,"绕 6 圈 = 先绕 2 再绕 3（可分解，6 = 2×3）","#2c3e50")
for y1,y2 in [(380,345),(300,268),(220,205)]:
    b+=f'<line x1="{cx}" y1="{y1}" x2="{cx}" y2="{y2}" stroke="#888" stroke-dasharray="4 3"/>\n'
b+=T(cx,95,"⋮　一层层往上叠，取极限",13,"middle")
# dust
import random
random.seed(3)
for i in range(64):
    bits=format(i,'06b'); x=60
    for j,bit in enumerate(bits): x+= (int(bit))*110/(2**j)
    b+=f'<circle cx="{x+20}" cy="62" r="2" fill="#2c3e50"/>\n'
b+=T(cx+130,66,"顶端：螺线管（横截面是分叉的“尘埃”）",13)
b+=T(20,450,"读法：圈数 = 整数；两段首尾相接 = 加法；两个覆盖叠起来 = 乘法；",13)
b+=T(20,470,"不能拆成两个更小覆盖的覆盖 = 素数；你在第 n 层的哪一片上 = 除以 n 的余数。",13)
svg("fig1-tower.svg",640,490,b)

# ---------- fig2: mirror & contact ----------
N=50; x0=40; dx=11; W=x0*2+dx*(N-1)
b=T(20,28,f"图 2　镜子与接触点（以 N = {N} 为例）",16,weight="bold")
yA,yB=110,190
b+=T(20,yA-58,"上排：n 是素数的位置；下排：镜子另一侧 N − n 是素数的位置",13)
# thickened bands: coprime to 30
for n in range(1,N):
    x=x0+(n-1)*dx
    if math_gcd:=None: pass
for n in range(1,N):
    x=x0+(n-1)*dx
    if math.gcd(n,30)==1:
        b+=f'<rect x="{x-4.5}" y="{yA-12}" width="9" height="24" fill="#f5d7d3"/>\n'
    if math.gcd(N-n,30)==1:
        b+=f'<rect x="{x-4.5}" y="{yB-12}" width="9" height="24" fill="#d6e4f0"/>\n'
b+=f'<line x1="{x0-10}" y1="{yA}" x2="{x0+(N-2)*dx+10}" y2="{yA}" stroke="#999"/>\n'
b+=f'<line x1="{x0-10}" y1="{yB}" x2="{x0+(N-2)*dx+10}" y2="{yB}" stroke="#999"/>\n'
for n in range(1,N):
    x=x0+(n-1)*dx
    both=isprime(n) and isprime(N-n)
    if both:
        b+=f'<rect x="{x-6}" y="{yA-18}" width="12" height="{yB-yA+36}" fill="none" stroke="#27ae60" stroke-width="2.5" rx="4"/>\n'
    if isprime(n): b+=f'<circle cx="{x}" cy="{yA}" r="4.5" fill="#c0392b"/>\n'
    if isprime(N-n): b+=f'<circle cx="{x}" cy="{yB}" r="4.5" fill="#2471a3"/>\n'
    if n%5==0: b+=T(x,yB+32,str(n),11,"middle",fill="#666")
mx=x0+(N/2-1)*dx
b+=f'<line x1="{mx}" y1="{yA-30}" x2="{mx}" y2="{yB+20}" stroke="#555" stroke-dasharray="5 4"/>\n'
b+=T(mx,yA-34,"镜子轴 N/2",12,"middle",fill="#555")
b+=T(20,yB+60,"绿框 = 接触点：n 和 N − n 同时是素数（3+47, 7+43, 13+37, 19+31 及其镜像）。",13)
b+=T(20,yB+80,"浅色底 = “加粗”的素数区域：不被 2、3、5 整除的位置（低分辨率下看起来像素数的地方）。",13)
b+=T(20,yB+100,"浅色底的上下重叠 = 不上色的接触面，它只用局部（余数）信息就能算出来，给出预测的接触个数。",13)
svg("fig2-mirror.svg",W+20,yB+120,b)

# ---------- fig3: colours ----------
b=T(20,28,"图 3　给每个点上色：奇偶障碍长什么样",16,weight="bold")
y1,y2=90,170
b+=T(20,y1-30,"上排：真实的数，按素因子个数的奇偶上色（红 = 奇数个，蓝 = 偶数个）；素数全是红色",13)
for n in range(2,N):
    x=x0+(n-1)*dx
    col="#c0392b" if Omega(n)%2 else "#2471a3"
    r=5 if isprime(n) else 3
    b+=f'<circle cx="{x}" cy="{y1}" r="{r}" fill="{col}"/>\n'
b+=T(20,y2-30,"下排：筛法（只看余数）眼里的样子：没有颜色，只有“像不像素数”的浓淡",13)
for n in range(2,N):
    x=x0+(n-1)*dx
    g="#555" if math.gcd(n,30)==1 else "#ccc"
    b+=f'<circle cx="{x}" cy="{y2}" r="3.5" fill="{g}"/>\n'
b+=T(20,y2+40,"Selberg 的例子：可以造出一种“假素数”，在下排的眼睛里和真素数一模一样，",13)
b+=T(20,y2+60,"却全部落在蓝色的数上，一个素数也不含。",13)
b+=T(20,y2+80,"所以只用下排信息的论证，不可能证明“某处一定有素数”。证明必须能看见颜色。",13)
svg("fig3-colour.svg",W+80,y2+100,b)

# ---------- fig4: phi curve ----------
Wd,Ht=640,380; ox,oy=70,320; sx,sy=200,220
def P(x,y): return (ox+x*sx, oy-y*sy)
b=T(20,28,"图 4　为什么“信息量小于 1”就够了",16,weight="bold")
b+=f'<line x1="{ox}" y1="{oy}" x2="{ox+2.6*sx}" y2="{oy}" stroke="#333"/>\n<line x1="{ox}" y1="{oy}" x2="{ox}" y2="{oy-1.2*sy}" stroke="#333"/>\n'
pts=[]
for i in range(0,261):
    x=i/100; y= (x*math.log(x) if x>0 else 0)-x+1
    if y<=1.18: pts.append(P(x,y))
b+='<polyline fill="none" stroke="#2471a3" stroke-width="2.5" points="'+" ".join(f"{a:.1f},{c:.1f}" for a,c in pts)+'"/>\n'
xa,ya=P(0,1); xb,yb=P(2.6,1)
b+=f'<line x1="{xa}" y1="{ya}" x2="{xb}" y2="{yb}" stroke="#c0392b" stroke-dasharray="6 4"/>\n'
b+=T(xb-5,ya-8,"高度 1：一个接触点都没有时，信息量至少这么多",12,"end",fill="#c0392b")
b+=f'<circle cx="{xa}" cy="{ya}" r="5" fill="#c0392b"/>\n'
x1_,y1_=P(1,0); b+=f'<circle cx="{x1_}" cy="{y1_}" r="5" fill="#27ae60"/>\n'
b+=T(x1_,y1_+20,"1：实际接触 = 预测接触",12,"middle",fill="#27ae60")
b+=T(ox,oy+20,"0",12,"middle"); b+=T(P(2,0)[0],oy+20,"2",12,"middle")
b+=T(ox+2.6*sx,oy+38,"横轴：实际接触率 ÷ 预测接触率",12,"end")
b+=T(ox-8,oy-1.2*sy-6,"纵轴：剩余信息量 Î 的下界 ψ",12,"start")
b+=T(P(0.05,0)[0]+40,P(0,0.55)[1],"ψ(x) = x·ln x − x + 1",13,fill="#2471a3")
b+=T(20,400,"信息量 Î 总是高于这条曲线。曲线在 x = 0（没有接触）处等于 1，所以 Î < 1 就排除了“没有接触”。",12)
svg("fig4-phi.svg",Wd,415,b)
# ---------- fig5: corridor light-column, height baffle & zipper ----------
b=""
b+=T(20,26,"图 5　二维走廊光柱、高度挡板与“拉链错位”（以 N = 160、W = 6 为例）",15,weight="bold")

# Panel (a): light-column folding in symmetric space
b+='<rect x="18" y="42" width="300" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(28,60,"(a) 光柱对折：对称空间（面积独立）",12,weight="bold",fill="#222")
ax,ayT,ayB=60,80,186
ayM=(ayT+ayB)/2
cw,cg=34,7
b+=f'<line x1="{ax-9}" y1="{ayT}" x2="{ax-9}" y2="{ayB}" stroke="#999" stroke-width="1"/>\n'
b+=T(ax-13,ayT+4,"160",10,"end","#666")
b+=T(ax-13,ayM+4,"80",10,"end","#b7770d","bold")
b+=T(ax-13,ayB+4,"0",10,"end","#666")
dead_lbl={0:"2|n",2:"2|n",3:"3|n",4:"2|n"}
for t in range(6):
    cx=ax+t*(cw+cg); mx=cx+cw/2
    if t==5:
        b+=f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#fef5e7" stroke="#d68910" stroke-width="1.8"/>\n'
        sw=cw/7
        b+=f'<rect x="{cx+1}" y="{ayT+1}" width="{sw:.1f}" height="{ayB-ayT-2}" fill="#d5dbdb" fill-opacity="0.7"/>\n'
        b+=f'<rect x="{cx+6*sw:.1f}" y="{ayT+1}" width="{sw-1:.1f}" height="{ayB-ayT-2}" fill="#d5dbdb" fill-opacity="0.7"/>\n'
        for k in range(1,7):
            b+=f'<line x1="{cx+k*sw:.1f}" y1="{ayT+1}" x2="{cx+k*sw:.1f}" y2="{ayB-1}" stroke="#d68910" stroke-width="0.7" stroke-dasharray="2 2"/>\n'
        b+=T(mx,ayT+22,"5↔5",10,"middle","#9c640c","bold")
        b+=T(mx,ayB-14,"×5/7",10,"middle","#9c640c","bold")
    elif t==1:
        b+=f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#ffffff" stroke="#999" stroke-width="1"/>\n'
        b+=T(mx,ayT+22,"折→3",10,"middle","#555")
        b+=T(mx,ayB-14,"撞死区",9.5,"middle","#777")
    else:
        b+=f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#eeeeee" stroke="#cccccc" stroke-width="1"/>\n'
        b+=T(mx,ayT+22,"死",10,"middle","#888")
        b+=T(mx,ayB-14,dead_lbl[t],9.5,"middle","#888")
    b+=T(mx,ayB+13,str(t),10,"middle","#222" if t==5 else "#666","bold" if t==5 else "normal")
b+=f'<line x1="{ax-9}" y1="{ayM}" x2="{ax+6*cw+5*cg+4}" y2="{ayM}" stroke="#d68910" stroke-width="1.3" stroke-dasharray="5 3"/>\n'
b+=T(180,211,"t mod 6（仅 t=5 自镜像，再切 p=7 面积×5/7）",10.5,"middle","#555")

# Panel (b): zoom into corridor t=5 with height baffle n=49
b+='<rect x="330" y="42" width="332" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(340,60,"(b) 放大 t = 5 光柱：高度挡板导致红蓝混居",12,weight="bold",fill="#222")
b+='<rect x="344" y="70" width="304" height="20" rx="4" fill="#e5e7e9" stroke="#bbbbbb" stroke-width="1"/>\n'
b+=T(496,84,"天花板投影（筛法视角）：整条走廊同影，分不清红蓝",10.2,"middle","#444")
txL,txR,ty,th=344,648,118,46
b+=f'<rect x="{txL}" y="{ty}" width="{txR-txL}" height="{th}" rx="8" fill="#fef5e7" stroke="#d68910" stroke-width="1.5"/>\n'
def mapX(n): return 356+(n/160)*280
x49=mapX(49)
b+=f'<line x1="{x49:.1f}" y1="{ty-8}" x2="{x49:.1f}" y2="{ty+th+10}" stroke="#333" stroke-width="1.4" stroke-dasharray="4 3"/>\n'
b+=T(x49,ty+th+23,"挡板 49 = 7²",10,"middle","#222","bold")
pts_t5=[n for n in range(1,160) if math.gcd(n,160)==1 and n%6==5]
for i,n in enumerate(pts_t5):
    cx=mapX(n); cy=ty+th/2+(-7 if i%2==0 else 7)
    pr=isprime(n)
    col="#c0392b" if pr else "#2471a3"
    r=5.2 if pr else 6.4
    b+=f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r}" fill="{col}" stroke="white" stroke-width="1"/>\n'
    if not pr:
        lbl={77:"77=7×11",119:"119",143:"143"}[n]
        lx=cx if n==77 else (cx-4 if n==119 else cx+4)
        b+=f'<line x1="{cx:.1f}" y1="{cy-r:.1f}" x2="{cx:.1f}" y2="{ty-2}" stroke="#2471a3" stroke-width="0.8" stroke-dasharray="2 2"/>\n'
        b+=T(lx,ty-5,lbl,9.5,"middle","#2471a3","bold")
b+=T(388,209,"< 49 全红（素数）",10.5,"middle","#c0392b")
b+=T(554,209,"≥ 49 红蓝混居（17 红 / 3 蓝）",10.5,"middle","#2471a3")

# Panel (c): folded mirror comparison (real vs zipper counterfeit)
b+='<rect x="18" y="230" width="644" height="202" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(28,250,"(c) 沿 N/2 = 80 对折：真实整数（左，无串通）vs 拉链错位替身（右，同影但零接触）",12,weight="bold",fill="#222")
b+=f'<line x1="340" y1="262" x2="340" y2="422" stroke="#d5dbdb" stroke-width="1.2" stroke-dasharray="4 3"/>\n'

real_pairs=[(n,160-n,isprime(n),isprime(160-n)) for n in pts_t5 if n<80]
zip_pairs=[(i%2==0,i%2==1) for i in range(10)]

def draw_fold(x_start,step,pairs,title,tcol,sub,is_zip):
    xc=x_start+4.5*step
    b_loc=T(xc,272,title,11,"middle",tcol,"bold")
    yT,yM,yB=302,338,374
    bx=x_start-16; bw=9*step+32
    b_loc+=f'<rect x="{bx}" y="{yT-14}" width="{bw}" height="28" rx="6" fill="#fef5e7" stroke="#e6cfa3" stroke-width="1"/>\n'
    b_loc+=f'<rect x="{bx}" y="{yB-14}" width="{bw}" height="28" rx="6" fill="#fef5e7" stroke="#e6cfa3" stroke-width="1"/>\n'
    b_loc+=f'<line x1="{bx-4}" y1="{yM}" x2="{bx+bw+4}" y2="{yM}" stroke="#d68910" stroke-width="1.2" stroke-dasharray="5 3"/>\n'
    for i,item in enumerate(pairs):
        cx=x_start+i*step
        if not is_zip:
            na,nb,pa,pb=item
        else:
            pa,pb=item
        rr=pa and pb
        if rr:
            b_loc+=f'<line x1="{cx}" y1="{yT+8}" x2="{cx}" y2="{yB-8}" stroke="#27ae60" stroke-width="3"/>\n'
            b_loc+=f'<circle cx="{cx}" cy="{yM}" r="6" fill="#27ae60"/>\n'
            b_loc+=T(cx,yM+3.5,"✓",9,"middle","white","bold")
        else:
            b_loc+=f'<line x1="{cx}" y1="{yT+8}" x2="{cx}" y2="{yB-8}" stroke="#999" stroke-width="1.1" stroke-dasharray="3 2"/>\n'
            sc="#c0392b" if is_zip else "#888"
            b_loc+=f'<circle cx="{cx}" cy="{yM}" r="6" fill="white" stroke="{sc}" stroke-width="1.1"/>\n'
            b_loc+=T(cx,yM+3.2,"×",9,"middle",sc,"bold")
        b_loc+=f'<circle cx="{cx}" cy="{yT}" r="6.8" fill="{"#c0392b" if pb else "#2471a3"}" stroke="white" stroke-width="1.1"/>\n'
        b_loc+=f'<circle cx="{cx}" cy="{yB}" r="6.8" fill="{"#c0392b" if pa else "#2471a3"}" stroke="white" stroke-width="1.1"/>\n'
        if not is_zip:
            b_loc+=T(cx,yT-17,str(nb),8.8,"middle","#222" if pb else "#2471a3","normal" if pb else "bold")
            b_loc+=T(cx,yB+25,str(na),8.8,"middle","#222" if pa else "#2471a3","normal" if pa else "bold")
        else:
            b_loc+=T(cx,yT-17,"红" if pb else "蓝",9,"middle","#c0392b" if pb else "#2471a3")
            b_loc+=T(cx,yB+25,"红" if pa else "蓝",9,"middle","#c0392b" if pa else "#2471a3")
    b_loc+=T(xc,419,sub,10,"middle","#555")
    return b_loc

b+=draw_fold(58,27,real_pairs,"真实切片：7 对红↔红接触（Î ≈ 0）","#27ae60","绿柱 = 素数对（11+149、23+137、……、71+89）",False)
b+=draw_fold(380,27,zip_pairs,"拉链替身：单侧各 5 红 5 蓝，红↔红 = 0（Î ≥ 1）","#c0392b","总点数与单侧密度完全不变，纯筛法无法区分左右",True)

b+=T(20,452,"读法：覆盖塔对称只保证 (a) 的亮光柱面积；筛法只能从天花板统计走廊总点数，分不清 (c) 左和 (c) 右；",12.5)
b+=T(20,472,"熵公设直接约束对折配对，相当于明令禁止光柱内部的红蓝珠子排成 (c) 右那样的错齿拉链。",12.5)
svg("fig5-zipper.svg",680,484,b)

# ---------- fig6: three-cut slimming & 4D relaxation compass ----------
b='<defs>\n'
for mid,col in [("ag","#27ae60"),("ar","#c0392b"),("am","#7f8c8d")]:
    b+=f'<marker id="{mid}" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse"><path d="M 0 1 L 10 5 L 0 9 z" fill="{col}"/></marker>\n'
b+='</defs>\n'
b+=T(20,27,"图 6　三刀瘦身法（Lean 4 验证）与围绕熵公设的四维放宽罗盘",16,weight="bold")

# Left panel (a): Three-cut slimming
b+='<rect x="18" y="42" width="302" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b+=T(30,62,"(a) 三刀瘦身：剥去多余脂肪，直抵等价最小核",12,weight="bold",fill="#2c3e50")

# Upper mini-plot: psi(x) vs psiMinus(x)
px0,py0,pw,ph=54,186,246,98
xmax,ymax=3.15,3.0
sx=lambda x: px0+(x/xmax)*pw
sy=lambda y: py0-(y/ymax)*ph
def psi_f(x): return 1.0 if x<=0 else x*math.log(x)-x+1.0
b+=f'<rect x="{sx(1):.1f}" y="{sy(ymax):.1f}" width="{sx(xmax)-sx(1):.1f}" height="{sy(0)-sy(ymax):.1f}" fill="#fdf2e9"/>\n'
b+=T(sx(2.08),sy(ymax)-6,"第一刀：右侧罚分归零",8.8,"middle","#d35400","bold")
b+=f'<line x1="{px0}" y1="{py0}" x2="{px0+pw+6}" y2="{py0}" stroke="#666" stroke-width="1.1"/>\n'
b+=f'<line x1="{px0}" y1="{py0}" x2="{px0}" y2="{sy(ymax)-4}" stroke="#666" stroke-width="1.1"/>\n'
b+=f'<line x1="{px0}" y1="{sy(1):.1f}" x2="{px0+pw+4}" y2="{sy(1):.1f}" stroke="#c0392b" stroke-width="1.2" stroke-dasharray="4 3"/>\n'
b+=T(px0-5,sy(1)+3.5,"1",9.5,"end","#c0392b","bold")
b+=T(px0-5,sy(0)+3.5,"0",9.5,"end","#555")
b+=T(px0-5,sy(2)+3.5,"2",9.2,"end","#555")
for tk,lbl in [(0,"0"),(1,"1"),(2,"2"),(2.718,"e")]:
    b+=f'<line x1="{sx(tk):.1f}" y1="{py0}" x2="{sx(tk):.1f}" y2="{py0+3}" stroke="#666"/>\n'
    b+=T(sx(tk),py0+13,lbl,8.8,"middle","#555")
b+=T(sx(1.58),py0+24,"x = R / K（实际 ÷ 预测）",8.8,"middle","#555")
# Original right wing psi(x)
pts_r=" ".join(f"{sx(1+(xmax-1)*i/40):.1f},{sy(min(ymax,psi_f(1+(xmax-1)*i/40))):.1f}" for i in range(41))
b+=f'<polyline points="{pts_r}" fill="none" stroke="#d35400" stroke-width="1.6" stroke-dasharray="4 2.5"/>\n'
# Slimmed psiMinus(x)
pts_m=" ".join(f"{sx(i/30):.1f},{sy(psi_f(i/30)):.1f}" for i in range(31))+f" {sx(xmax):.1f},{sy(0):.1f}"
b+=f'<polyline points="{pts_m}" fill="none" stroke="#27ae60" stroke-width="2.4"/>\n'
b+=T(sx(0.45),sy(0.55),"ψ⁻(x)",9,"start","#27ae60","bold")
# N=10 spike
b+=f'<line x1="{sx(2):.1f}" y1="{sy(2.77):.1f}" x2="{sx(2):.1f}" y2="{sy(0.1):.1f}" stroke="#27ae60" stroke-width="1.2" stroke-dasharray="2.5 2" marker-end="url(#ag)"/>\n'
b+=f'<circle cx="{sx(2):.1f}" cy="{sy(2.77):.1f}" r="3.6" fill="#d35400" stroke="white" stroke-width="0.9"/>\n'
b+=f'<circle cx="{sx(2):.1f}" cy="{sy(0):.1f}" r="3.6" fill="#27ae60" stroke="white" stroke-width="0.9"/>\n'
b+=T(sx(1.92),sy(2.65),"N=10: 2.77→0",8.4,"end","#d35400","bold")
# Zero contact wall
b+=f'<circle cx="{sx(0):.1f}" cy="{sy(1):.1f}" r="4" fill="#c0392b" stroke="white" stroke-width="1"/>\n'
b+=T(sx(0.08),sy(1.22),"零接触=1",8.5,"start","#c0392b","bold")

# Middle: Budget bar (Cut 2: W = 1)
b+=T(30,226,"第二刀（W = 1 单一互素大厅，K₁ > 0 无条件成立）：",9.2,weight="bold",fill="#2c3e50")
bx,by,bw,bh=30,234,276,17
b+=f'<rect x="{bx}" y="{by}" width="{bw}" height="{bh}" rx="3" fill="#edf1f5" stroke="#bcc5ce" stroke-width="0.9"/>\n'
w_c2=bw*0.0657
w_chi=bw*(1/7)
b+=f'<rect x="{bx}" y="{by}" width="{w_c2:.1f}" height="{bh}" rx="3" fill="#27ae60"/>\n'
b+=f'<rect x="{bx+w_c2:.1f}" y="{by}" width="{w_chi-w_c2:.1f}" height="{bh}" fill="#d6e4f0" stroke="#2471a3" stroke-width="0.9" stroke-dasharray="2.5 1.5"/>\n'
b+=f'<line x1="{bx+bw}" y1="{by-2}" x2="{bx+bw}" y2="{by+bh+2}" stroke="#c0392b" stroke-width="1.8"/>\n'
b+=T(bx+w_chi+5,by+12,"6.6%（Lean χ² < 1/7）",8.3,"start","#2471a3","bold")
b+=T(bx+bw-5,by+12,"余量 >85%",8.3,"end","#555")
b+=T(bx,by+29,"奇素数未切代价 ≈ ψ(C₂) = 0.0657",8.3,"start","#555")
b+=T(bx+bw,by+29,"零接触线 1.0",8.3,"end","#c0392b","bold")

# Lower: Cut 3 equivalence chain
b+=T(30,282,"第三刀（Lean 4：Slim.lean 零 sorry 证明）：",9.2,weight="bold",fill="#2c3e50")
b+='<rect x="30" y="290" width="276" height="32" rx="5" fill="#eafaf1" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(168,310,"Î₁ < 1  ⇒  Î₁⁻ < 1  ⇒  ψ⁻(R/K₁) < 1  ⟺  r*(N) > 0",9.1,"middle","#1e8449","bold")

# Right panel (b): 4D Relaxation Compass
b+='<rect x="334" y="42" width="328" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b+=T(346,62,"(b) 以最小核 / 熵公设为原点的四维放宽罗盘",12,weight="bold",fill="#2c3e50")

cx,cy=498,196
# Axes
b+=f'<line x1="{cx}" y1="{cy-26}" x2="{cx}" y2="117" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx}" y1="{cy+26}" x2="{cx}" y2="274" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx+58}" y1="{cy}" x2="574" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx-58}" y1="{cy}" x2="422" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'

# Origin box
b+=f'<rect x="{cx-58}" y="{cy-25}" width="116" height="50" rx="7" fill="#fdedec" stroke="#c0392b" stroke-width="1.8"/>\n'
b+=T(cx,cy-4,"原点：熵公设/最小核",9.5,"middle","#c0392b","bold")
b+=T(cx,cy+13,"∀N · 真素数 · 镜像",8.2,"middle","#444")

# North: Axis 1
b+=f'<rect x="{cx-124}" y="76" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(cx,92,"轴一：加自由度 / 共享预算",9.2,"middle","#1e8449","bold")
b+=T(cx,107,"三素数 · 几乎所有 N · Tao(2016) · Green–Tao",8.1,"middle","#555")

# South: Axis 3
b+=f'<rect x="{cx-124}" y="276" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(cx,292,"轴三：退回单侧边际（p_t, q_t）",9.2,"middle","#1e8449","bold")
b+=T(cx,307,"SW → BV(θ=½) → GRH(显式) → EH(θ=1)",8.1,"middle","#555")

# East: Axis 2
b+='<rect x="576" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(614,173,"轴二：",8.7,"middle","#1e8449","bold")
b+=T(614,186,"粗粒化",8.7,"middle","#1e8449","bold")
b+=T(614,203,"陈氏 1+2",8,"middle","#444")
b+=T(614,215,"筛法上界",8,"middle","#555")
b+=T(614,227,"颜色 λ",8,"middle","#555")

# West: Axis 4
b+='<rect x="344" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(382,173,"轴四：",8.7,"middle","#1e8449","bold")
b+=T(382,186,"换几何舞台",8.5,"middle","#1e8449","bold")
b+=T(382,203,"F_q[t] 高次",7.9,"middle","#444")
b+=T(382,215,"x²+y⁴ 等",7.9,"middle","#555")
b+=T(382,227,"Type II",7.9,"middle","#2471a3","bold")

# Gatekeeper pills
def pill(x,y,w,txt_s,col,bg):
    return (f'<rect x="{x}" y="{y}" width="{w}" height="19" rx="9.5" fill="{bg}" stroke="{col}" stroke-width="1"/>\n'
            +T(x+w/2,y+12.8,txt_s,7.8,"middle",col,"bold"))
b+=pill(cx+10,127,92,"闸门 8.1 稀疏删除","#d35400","#fdf2e9")
b+=pill(526,246,118,"闸门 8.3/8.4 拉链替身","#c0392b","#fdedec")
b+=pill(344,246,98,"闸门 8.2 低次 t²+t","#2471a3","#eaf2f8")

b+=T(20,358,"读法：(a) Lean 4 严格证明剥去多余上界与分片后，最小核与哥德巴赫双向等价（难度守恒）；",12.5)
b+=T(20,378,"(b) 轴一止于 8.1，轴二与轴三止于 8.3/8.4；未来突破需把轴四的 Type II 乘法干涉移植回原点。",12.5)
svg("fig6-slim-compass.svg",680,390,b)
print("ok")
