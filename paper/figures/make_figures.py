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
b+=T(20,30,"图 2　圆的覆盖塔：不先定义整数，整数和素数自己冒出来",16,weight="bold")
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
b=T(20,28,f"图 3　镜子与接触点（以 N = {N} 为例）",16,weight="bold")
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
b=T(20,28,"图 4　给每个点上色：奇偶障碍长什么样",16,weight="bold")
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
b=T(20,28,"图 6　为什么“信息量小于 1”就够了",16,weight="bold")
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
b+=T(20,26,"图 5　余数通道、高度界限与“拉链式错位”（以 N = 160、W = 6 为例）",15,weight="bold")

# Panel (a): light-column folding in symmetric space
b+='<rect x="18" y="42" width="300" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(28,60,"(a) 通道对折：对称空间（面积独立相乘）",12,weight="bold",fill="#222")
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
        b+=T(mx,ayB-14,"落入死区",9.0,"middle","#777")
    else:
        b+=f'<rect x="{cx}" y="{ayT}" width="{cw}" height="{ayB-ayT}" rx="4" fill="#eeeeee" stroke="#cccccc" stroke-width="1"/>\n'
        b+=T(mx,ayT+22,"死",10,"middle","#888")
        b+=T(mx,ayB-14,dead_lbl[t],9.5,"middle","#888")
    b+=T(mx,ayB+13,str(t),10,"middle","#222" if t==5 else "#666","bold" if t==5 else "normal")
b+=f'<line x1="{ax-9}" y1="{ayM}" x2="{ax+6*cw+5*cg+4}" y2="{ayM}" stroke="#d68910" stroke-width="1.3" stroke-dasharray="5 3"/>\n'
b+=T(180,211,"t mod 6（只有 t=5 映到自己，再看 p=7 面积×5/7）",10.2,"middle","#555")

# Panel (b): zoom into corridor t=5 with height baffle n=49
b+='<rect x="330" y="42" width="332" height="176" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(340,60,"(b) 放大 t = 5 这一片：越过 49 = 7² 后红蓝同住一片",11.5,weight="bold",fill="#222")
b+='<rect x="344" y="70" width="304" height="20" rx="4" fill="#e5e7e9" stroke="#bbbbbb" stroke-width="1"/>\n'
b+=T(496,84,"只看余数（筛法视角）：整片投下同一道影子，分不清红蓝",9.8,"middle","#444")
txL,txR,ty,th=344,648,118,46
b+=f'<rect x="{txL}" y="{ty}" width="{txR-txL}" height="{th}" rx="8" fill="#fef5e7" stroke="#d68910" stroke-width="1.5"/>\n'
def mapX(n): return 356+(n/160)*280
x49=mapX(49)
b+=f'<line x1="{x49:.1f}" y1="{ty-8}" x2="{x49:.1f}" y2="{ty+th+10}" stroke="#333" stroke-width="1.4" stroke-dasharray="4 3"/>\n'
b+=T(x49,ty+th+23,"界限 49 = 7²",10,"middle","#222","bold")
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
b+=T(554,209,"≥ 49 红蓝同片（17 红 / 3 蓝）",10.5,"middle","#2471a3")

# Panel (c): folded mirror comparison (real vs zipper counterfeit)
b+='<rect x="18" y="230" width="644" height="202" rx="8" fill="#fafafa" stroke="#d5dbdb" stroke-width="1"/>\n'
b+=T(28,250,"(c) 沿 N/2 = 80 对折：真实的数（左）与错位排列的假权重（右）",12,weight="bold",fill="#222")
b+=f'<line x1="340" y1="262" x2="340" y2="422" stroke="#d5dbdb" stroke-width="1.2" stroke-dasharray="4 3"/>\n'

real_pairs=[(n,160-n,isprime(n),isprime(160-n)) for n in pts_t5 if n<80]
zip_pairs=[(i%2==0,i%2==1) for i in range(10)]

def draw_fold(x_start,step,pairs,title,tcol,sub,is_zip):
    xc=x_start+4.5*step
    b_loc=T(xc,272,title,10.6,"middle",tcol,"bold")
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
    b_loc+=T(xc,419,sub,9.8,"middle","#555")
    return b_loc

b+=draw_fold(58,27,real_pairs,"真实的数：7 处红对红接触（Î ≈ 0）","#27ae60","绿线 = 接触点（11+149、23+137、……、71+89）",False)
b+=draw_fold(380,27,zip_pairs,"拉链式错位：每侧仍是 5 红 5 蓝，接触 = 0（Î ≥ 1）","#c0392b","总点数与单侧比例完全不变，只看余数的筛法分不开左右",True)

b+=T(20,452,"读法：空间对称只保证 (a) 的通道面积；筛法只统计整片的总点数，分不开 (c) 的左右两图；",12.5)
b+=T(20,472,"熵公设直接约束镜子两侧的配对，排除掉 (c) 右边那种处处错开的拉链式排列。",12.5)
svg("fig5-zipper.svg",680,484,b)

# ---------- fig6: three-step weakening & 4D relaxation directions ----------
b='<defs>\n'
for mid,col in [("ag","#27ae60"),("ar","#c0392b"),("am","#7f8c8d")]:
    b+=f'<marker id="{mid}" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="5" markerHeight="5" orient="auto-start-reverse"><path d="M 0 1 L 10 5 L 0 9 z" fill="{col}"/></marker>\n'
b+='</defs>\n'
b+=T(20,27,"图 7　把公设削弱到最小，以及四个放宽方向",15.5,weight="bold")

# Left panel (a): Three-step weakening
b+='<rect x="18" y="42" width="302" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b+=T(30,62,"(a) 三步削弱：去掉多余要求，剩下等价的最小核心",11.4,weight="bold",fill="#2c3e50")

# Upper mini-plot: psi(x) vs psiMinus(x)
px0,py0,pw,ph=54,186,246,98
xmax,ymax=3.15,3.0
sx=lambda x: px0+(x/xmax)*pw
sy=lambda y: py0-(y/ymax)*ph
def psi_f(x): return 1.0 if x<=0 else x*math.log(x)-x+1.0
b+=f'<rect x="{sx(1):.1f}" y="{sy(ymax):.1f}" width="{sx(xmax)-sx(1):.1f}" height="{sy(0)-sy(ymax):.1f}" fill="#fdf2e9"/>\n'
b+=T(sx(2.08),sy(ymax)-6,"第一步：接触偏多时不计信息",8.6,"middle","#d35400","bold")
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
b+=T(sx(0.08),sy(1.22),"无接触=1",8.5,"start","#c0392b","bold")

# Middle: Budget bar (Step 2: w = 1)
b+=T(30,226,"第二步（退回 w = 1，不按余数分片，K₁ > 0 自动成立）：",8.8,weight="bold",fill="#2c3e50")
bx,by,bw,bh=30,234,276,17
b+=f'<rect x="{bx}" y="{by}" width="{bw}" height="{bh}" rx="3" fill="#edf1f5" stroke="#bcc5ce" stroke-width="0.9"/>\n'
w_c2=bw*0.0657
w_chi=bw*(1/7)
b+=f'<rect x="{bx}" y="{by}" width="{w_c2:.1f}" height="{bh}" rx="3" fill="#27ae60"/>\n'
b+=f'<rect x="{bx+w_c2:.1f}" y="{by}" width="{w_chi-w_c2:.1f}" height="{bh}" fill="#d6e4f0" stroke="#2471a3" stroke-width="0.9" stroke-dasharray="2.5 1.5"/>\n'
b+=f'<line x1="{bx+bw}" y1="{by-2}" x2="{bx+bw}" y2="{by+bh+2}" stroke="#c0392b" stroke-width="1.8"/>\n'
b+=T(bx+w_chi+5,by+12,"6.6%（χ² 上界 < 1/7）",8.3,"start","#2471a3","bold")
b+=T(bx+bw-5,by+12,"余量 > 85%",8.3,"end","#555")
b+=T(bx,by+29,"未分片的奇素数只占 ψ(C₂) ≈ 0.066",8.1,"start","#555")
b+=T(bx+bw,by+29,"无接触高度 1.0",8.1,"end","#c0392b","bold")

# Lower: Step 3 equivalence chain
b+=T(30,282,"第三步（削弱链与最小核心，已在 Lean 中检查）：",8.8,weight="bold",fill="#2c3e50")
b+='<rect x="30" y="290" width="276" height="32" rx="5" fill="#eafaf1" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(168,310,"Î₁ < 1  ⇒  Î₁⁻ < 1  ⇒  ψ⁻(R/K₁) < 1  ⟺  r*(N) > 0",9.1,"middle","#1e8449","bold")

# Right panel (b): 4D Relaxation Compass
b+='<rect x="334" y="42" width="328" height="292" rx="7" fill="#fafbfc" stroke="#d5dbe0" stroke-width="1.2"/>\n'
b+=T(346,62,"(b) 以公设为原点的四个放宽方向与反例检验",11.4,weight="bold",fill="#2c3e50")

cx,cy=498,196
# Axes
b+=f'<line x1="{cx}" y1="{cy-26}" x2="{cx}" y2="117" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx}" y1="{cy+26}" x2="{cx}" y2="274" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx+58}" y1="{cy}" x2="574" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'
b+=f'<line x1="{cx-58}" y1="{cy}" x2="422" y2="{cy}" stroke="#27ae60" stroke-width="1.8" marker-end="url(#ag)"/>\n'

# Origin box
b+=f'<rect x="{cx-58}" y="{cy-25}" width="116" height="50" rx="7" fill="#fdedec" stroke="#c0392b" stroke-width="1.8"/>\n'
b+=T(cx,cy-4,"原点：熵公设/最小核心",9.1,"middle","#c0392b","bold")
b+=T(cx,cy+13,"每个 N · 真素数 · 镜像",8.1,"middle","#444")

# North: Direction 1
b+=f'<rect x="{cx-124}" y="76" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(cx,92,"方向一：多加变量或取平均（共享预算）",8.9,"middle","#1e8449","bold")
b+=T(cx,107,"三素数 · 几乎所有 N · Tao(2016) · Green–Tao",8.1,"middle","#555")

# South: Direction 3
b+=f'<rect x="{cx-124}" y="276" width="248" height="39" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(cx,292,"方向三：只看单侧分布（p_t, q_t）",9.0,"middle","#1e8449","bold")
b+=T(cx,307,"SW → BV(θ=½) → GRH(显式) → EH(θ=1)",8.1,"middle","#555")

# East: Direction 2
b+='<rect x="576" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(614,173,"方向二：",8.6,"middle","#1e8449","bold")
b+=T(614,186,"放宽对象",8.6,"middle","#1e8449","bold")
b+=T(614,203,"陈氏 1+2",8,"middle","#444")
b+=T(614,215,"筛法上界",8,"middle","#555")
b+=T(614,227,"颜色 λ",8,"middle","#555")

# West: Direction 4
b+='<rect x="344" y="156" width="76" height="80" rx="5" fill="#fff" stroke="#27ae60" stroke-width="1.2"/>\n'
b+=T(382,173,"方向四：",8.6,"middle","#1e8449","bold")
b+=T(382,186,"换底层空间",8.5,"middle","#1e8449","bold")
b+=T(382,203,"F_q[t] 高次",7.9,"middle","#444")
b+=T(382,215,"x²+y⁴ 等",7.9,"middle","#555")
b+=T(382,227,"双线性估计",7.8,"middle","#2471a3","bold")

# Gatekeeper pills
def pill(x,y,w,txt_s,col,bg):
    return (f'<rect x="{x}" y="{y}" width="{w}" height="19" rx="9.5" fill="{bg}" stroke="{col}" stroke-width="1"/>\n'
            +T(x+w/2,y+12.8,txt_s,7.8,"middle",col,"bold"))
b+=pill(cx+10,127,92,"反例 B.1 稀疏删除","#d35400","#fdf2e9")
b+=pill(526,246,118,"反例 B.3/B.4 假权重","#c0392b","#fdedec")
b+=pill(344,246,98,"反例 B.2 低次 t²+t","#2471a3","#eaf2f8")

b+=T(20,358,"读法：(a) 去掉多余的上界和余数分片后，最弱版本与哥德巴赫本身等价；",12.5)
b+=T(20,378,"(b) 方向一被反例 B.1 排除，方向二、三被 B.3–B.4 排除；跨过奇偶障碍需要方向四里的双线性估计。",12.5)
svg("fig6-slim-compass.svg",680,390,b)
print("ok")

# ---------- fig7: two axes (averaging freedom x colour tolerance) ----------
Wd,Ht=700,470
ox,oy=110,380   # origin
b=T(20,28,"图 8　两条放宽轴：能拿来平均的自由度 × 对颜色的容忍（本文的整理）",16,weight="bold")
b+='<defs><marker id="ax7" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M 0 1 L 10 5 L 0 9 z" fill="#333"/></marker></defs>\n'
b+=f'<line x1="{ox}" y1="{oy}" x2="{Wd-30}" y2="{oy}" stroke="#333" stroke-width="1.5" marker-end="url(#ax7)"/>\n'
b+=f'<line x1="{ox}" y1="{oy}" x2="{ox}" y2="60" stroke="#333" stroke-width="1.5" marker-end="url(#ax7)"/>\n'
b+=T((ox+Wd-30)/2,oy+36,"横轴：能拿来平均的自由度（方向一，用到共享预算）→",13,"middle")
b+=f'<text x="40" y="{(oy+60)/2}" font-size="13" text-anchor="middle" fill="#222" transform="rotate(-90 40 {(oy+60)/2})">纵轴：对颜色（奇偶）的容忍（方向二）→</text>\n'
def box(x,y,w,h,title,sub,fill,stroke):
    s=f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="7" fill="{fill}" stroke="{stroke}" stroke-width="1.5"/>\n'
    s+=T(x+w/2,y+h/2-3,title,13,"middle",weight="bold")
    s+=T(x+w/2,y+h/2+15,sub,11,"middle",fill="#444")
    return s
# corner: Goldbach
b+=box(ox+8,oy-62,150,54,"两素数哥德巴赫","两条都不放松：未解","#fdecea","#c0392b")
# horizontal axis results
b+=box(ox+180,oy-62,120,54,"Linnik 型","p + q + K 个 2 的幂","#e8f6f3","#16a085")
b+=box(ox+315,oy-62,125,54,"几乎所有 N","对 N 平均；MRT 短区间","#e8f6f3","#16a085")
b+=box(ox+455,oy-62,115,54,"三素数","多一个变量 r","#e8f6f3","#16a085")
# vertical axis results
b+=box(ox+8,oy-150,190,54,"1 + 1.70 / 1 + 1.9（预印本）","另一边可为 rq，r ≤ q^(a−1)","#fef5e7","#d68910")
b+=box(ox+8,oy-238,190,54,"1 + 1.99681（GRH 下）","公众号文章，未经同行评审","#fef5e7","#d68910")
b+=box(ox+8,oy-318,190,54,"陈景润 1 + 2","另一边：素数或两素数之积","#fef5e7","#d68910")
# arrows hint
b+=T(ox+250,oy-200,"已知结果都至少放松了一条轴；",12,fill="#555")
b+=T(ox+250,oy-180,"能“看见颜色”又不需要平均的估计，",12,fill="#555")
b+=T(ox+250,oy-160,"正是熵公设直接假设的东西。",12,fill="#555")
b+=T(20,Ht-12,"注：纵轴上越往下越接近哥德巴赫（a 越小，另一边的两个素因子越悬殊；a = 1 就是哥德巴赫），但只要 a > 1，另一边仍然允许蓝色的数。",11,fill="#555")
svg("fig7-two-axes.svg",Wd,Ht,b)

# ---------- fig0: overview (postulate tree + coordinate system) ----------
Wd,Ht=780,450
b=T(20,28,"图 1　全文总图：公设树（左）与以公设为原点的坐标系（右）",16,weight="bold")
b+='<defs><marker id="a0" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="6" markerHeight="6" orient="auto"><path d="M 0 1 L 10 5 L 0 9 z" fill="#555"/></marker></defs>\n'
def bx0(x,y,w,h,l1,l2,fill,stroke,s1=11.5,s2=9.6,c1="#222"):
    s=f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="6" fill="{fill}" stroke="{stroke}" stroke-width="1.4"/>\n'
    if l2:
        s+=T(x+w/2,y+h/2-3,l1,s1,"middle",c1,"bold")+T(x+w/2,y+h/2+12,l2,s2,"middle","#444")
    else:
        s+=T(x+w/2,y+h/2+4,l1,s1,"middle",c1,"bold")
    return s
def ar(x1,y1,x2,y2,dash=False):
    d=' stroke-dasharray="4 3"' if dash else ''
    return f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="#555" stroke-width="1.3"{d} marker-end="url(#a0)"/>\n'
# panel (a)
b+='<rect x="14" y="42" width="410" height="372" rx="7" fill="#fafbfc" stroke="#d5dbe0"/>\n'
b+=T(26,62,"(a) 公设树：哥德巴赫是派生的，不是本源的",11.5,weight="bold",fill="#2c3e50")
b+=bx0(44,74,350,44,"根：耦合公设族（简单版）","平移和镜像不携带乘法信息，余数可见的部分除外","#fef9e7","#b7950b")
b+=T(410,132,"Π₃ 模式",9.5,"end","#7d6608")
xs=[30,128,226,324]; labs=[("熵公设 E","镜像 n ↔ N−n"),("孪生","(n, n+2)"),("k 元组","(n+h₁,…,n+h_k)"),("Bateman–Horn","多项式；Ulam 螺旋")]
for i,(x,(l1,l2)) in enumerate(zip(xs,labs)):
    hl=(i==0)
    b+=ar(219,118,x+44,146)
    b+=bx0(x,148,88,42,l1,l2,"#fdedec" if hl else "#fff","#c0392b" if hl else "#999",10.5,8.2,"#c0392b" if hl else "#222")
b+=T(410,228,"各枝都是 Π₃；定理 A* 对每一枝都成立",9.2,"end",fill="#555")
b+=bx0(30,250,140,40,"定理 B","Hardy–Littlewood 渐近公式","#fff","#999",10.5,8.6)
b+=ar(74,190,90,248)
b+=bx0(190,250,150,40,"命题 E：削到最弱","ψ⁻(R/K) < 1 ⇔ r*(N) > 0","#fff","#999",10.5,8.6)
b+=ar(74,190,250,248)
b+=bx0(190,328,150,44,"叶：哥德巴赫猜想","Π₁ 陈述","#fdecea","#c0392b",11.5,9.4,"#c0392b")
b+=ar(265,290,265,326)
b+=bx0(30,328,140,44,"HL-AP（猜想）","命题 D：推出熵公设 E","#f4f6f6","#999",10.5,8.6)
b+=ar(100,328,60,192,True)
b+=T(26,400,"定理 A：E′ ⇒ 足够大的偶数都是两素数之和（对任何集合成立）",9.4,fill="#555")
# panel (b)
X0=440
b+=f'<rect x="{X0}" y="42" width="326" height="372" rx="7" fill="#fafbfc" stroke="#d5dbe0"/>\n'
b+=T(X0+12,62,"(b) 坐标系：已知结果各放宽一条要求",11.5,weight="bold",fill="#2c3e50")
cx,cy=X0+163,232
b+=bx0(cx-62,cy-26,124,52,"原点：熵公设","每个 N · 真素数 · 镜像","#fdedec","#c0392b",11,8.8,"#c0392b")
b+=ar(cx,cy-26,cx,138); b+=ar(cx,cy+26,cx,322); b+=ar(cx+62,cy,X0+254,cy); b+=ar(cx-62,cy,X0+72,cy)
b+=bx0(cx-120,82,240,54,"方向一：取平均 / 多加变量","几乎所有 N · 三素数 · Tao(2016)","#fff","#27ae60",10.5,8.8,"#1e8449")
b+=bx0(cx-120,322,240,52,"方向三：只控制单侧分布","SW → BV → GRH → EH","#fff","#27ae60",10.5,8.8,"#1e8449")
b+=bx0(X0+256,cy-34,64,68,"方向二","","#fff","#27ae60",10,8,"#1e8449")
b+=T(X0+288,cy+14,"陈氏 1+2",8.2,"middle","#444")
b+=bx0(X0+6,cy-34,64,68,"方向四","","#fff","#27ae60",10,8,"#1e8449")
b+=T(X0+38,cy+14,"函数域等",8.2,"middle","#444")
b+=T(X0+163,394,"反例检验：稀疏删除集合挡住方向一；",9.2,"middle","#555")
b+=T(X0+163,408,"Selberg 假权重挡住方向二、三；t²+t 挡住方向四的低处",9.2,"middle","#555")
svg("fig0-overview.svg",Wd,Ht,b)
