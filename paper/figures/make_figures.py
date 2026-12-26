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
b+=T(ox-8,oy-1.2*sy-6,"纵轴：剩余信息量 Î 的下界 φ",12,"start")
b+=T(P(0.05,0)[0]+40,P(0,0.55)[1],"φ(x) = x·ln x − x + 1",13,fill="#2471a3")
b+=T(20,400,"信息量 Î 总是高于这条曲线。曲线在 x = 0（没有接触）处等于 1，所以 Î < 1 就排除了“没有接触”。",12)
svg("fig4-phi.svg",Wd,415,b)
print("ok")
