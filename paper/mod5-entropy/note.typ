#set document(title:"模 5 素数对的双通道抵消与加法碰撞熵", author:"OpenAI")
#let ink=rgb("#162f46")
#let teal=rgb("#006c69")
#let light=rgb("#edf6f4")
#let dim=rgb("#485f73")
#let rule=rgb("#c4d4d6")
#let fontset=("New Computer Modern","Noto Serif CJK SC")
#let sans=("Inter","Noto Sans CJK SC")
#set page(paper:"a4",margin:(x:20mm,top:22mm,bottom:22mm),
  header: [#set text(font:sans,size:8.4pt,fill:teal,weight:"bold")
    GOLDBACH  /  MATHEMATICAL NOTE #h(1fr) 模 5 双通道 · 证明草稿
    #v(3pt)#line(length:100%,stroke:.6pt+teal)],
  footer: [#line(length:100%,stroke:.5pt+rule)
    #v(3pt)#set text(font:sans,size:8pt,fill:dim)
    allenwoods/goldbach-conjecture   ·   PR 6   /   研究笔记   ·   2026-12-27
    #h(1fr)#context counter(page).display("1")  /  6])
#set text(font:fontset,lang:"zh",region:"cn",size:11.8pt,fill:ink)
#set par(leading:.85em,spacing:.89em,justify:true)
#show math.equation: set text(font:("New Computer Modern Math","Noto Serif CJK SC"))
#show math.equation.where(block:true):set block(above:9pt,below:9pt)
#show link: set text(fill:teal)
#let head(title,lead) = [
  #text(font:sans,weight:"bold",size:19.5pt,fill:ink)[#title]
  #v(6pt)
  #text(font:sans,size:10.6pt,fill:teal,weight:"medium")[#lead]
  #v(5pt)
  #line(length:100%,stroke:.55pt+rule)
]
#let sub(s) = block(above:13pt,below:7pt,sticky:true)[#text(font:sans,weight:"bold",size:12.6pt,fill:ink)[#s]]
#let hi(s) = block(width:100%,inset:(x:11pt,y:8pt),above:8pt,below:8pt,fill:light,stroke:(left:2pt+teal),breakable:false)[#text(fill:teal)[#s]]
#let sm(s) = block(above:7pt,below:5pt)[#set text(size:9.6pt,fill:dim);#set par(leading:0.65em);#s]
#let mv="https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf"
#let pv="https://real.mtak.hu/164172/1/PJ_DESCARTES_Conjecture1109.pdf"
#let pr="https://github.com/allenwoods/goldbach-conjecture/pull/6"
#let sal="https://arxiv.org/pdf/2106.00778#page=3"
#let lic="https://arxiv.org/pdf/2309.08522#page=2"
#head[模 5 素数对的双通道抵消与加法碰撞熵][无条件的加权均值估计，适用于一类给定的稀疏集合。逐点命题仍待证明。]

#sub[1　问题与归一化]
取 $X$ 充分大，$L=ln X$，$N in cal(N)_X=[X,2X] ∩ 10 bb(Z)$。按有序素数对 $p+q=N$ 中第一个素数的余数分组，$A$ 计 $p equiv plus.minus 1$，$B$ 计 $p equiv plus.minus 2$（模 5）。此时加数不可能为 5。令
$ T=A+B, quad Delta=A-B=sum_(p+q=N) chi_5 (p), quad M(N)=2 C_("twin") N/(ln N)^2 product_(ell divides N, ell>2) (ell-1)/(ell-2). $
这里 $chi_5$ 是模 5 的二次特征，$C_("twin")=product_(ell>2)(1-(ell-1)^(-2))$，乘积只取素数。$M$ 是 Hardy–Littlewood 预测的主项，本文只用 $M gt.double X\/L^2$。沿用 #link(pr)[PR 6] 的等权参照，取
$ J_5 = T/M D((A/T,B/T) || (1/2,1/2)), quad J_5=0 quad (T=0). $
由 Pinsker 不等式及 $D<=chi^2$，若 $T>0$，则 $Delta^2\/(2M T)<=J_5<=Delta^2\/(M T)<=|Delta|\/M$。由筛法 $T=O(M)$，故两个逐点目标 $J_5=o(1)$ 和 $Delta=o(M)$ 等价。两者都允许零表示。

#sub[2　一条加权估计]
令 $nu$ 是 $cal(N)_X$ 上任意概率分布。独立抽取 $2h$ 个样本，记前后两组各 $h$ 个样本和相同的概率为 $C_h (nu)$。若 $pi_h$ 是前 $h$ 个样本和的分布，则
$ C_h (nu)=sum_m pi_h (m)^2, quad H_2 (pi_h)=-ln C_h (nu). $
$H_2$ 是和分布的二阶 Rényi 熵。它衡量样本相加之后有多分散，与衡量两类配对失衡的 $J_5$ 作用不同。

#hi[*定理（本笔记的推导）*　存在绝对常数 $c>0$，使得对每个固定 $D>0$、每个整数 $h>=1$ 和任意 $nu$，均有
$ bb(E)_nu (abs(Delta)/M) lt.double_D L^(-D) + L^2 (X C_h (nu) exp(-c sqrt(L)))^(1/(2h)). $
左边换成 $bb(E)_nu J_5$ 仍成立。隐常数与 $h,nu$ 无关。因使用 Siegel 定理，阈值不保证有效。]

只要 $h ln L=o(sqrt(L))$ 且 $max(0,ln(X C_h (nu)))=o(sqrt(L))$，右端就按任意固定的对数幂衰减。第 5 页给出大小仅为 $X^(o(1))$ 的显式样本族。单点分布 $C_h=1$，估计不再有用。
#sub[如何理解这条估计]
不加限制地平均所有目标，容易掩盖一个给定的稀疏族。这里可以先指定取样分布，然后用它的加法结构判断估计是否有效。下面将分别处理平方数的倍数，以及比任意固定次幂序列还稀疏的一族样本。
#sm[状态　这是独立的证明草稿。无条件指不假设 GRH、逐点熵公设或素数对渐近公式。未做同行评审、形式化验证或文献优先权认定。]
#pagebreak()

#head[从两个通道到一个傅里叶系数][圆法分离主弧与次弧。分布的碰撞熵只在次弧估计中使用。]
#sub[3　编码与分弧]
记 $e(t)=exp(2 pi i t)$，在单位圆 $bb(R)\/bb(Z)$ 上取总质量 1 的测度。对 $j=1,2,3,4$，令
$ S_j (alpha)=sum_(p<=2X, p equiv j " (mod 5)") e(p alpha), quad F=2(S_1 S_4-S_2 S_3). $
由于交换两个加数不改变组别，且两种相反次序都应计入，正交性给出
$ Delta(N)=integral_0^1 F(alpha)e(-N alpha) dif alpha. $
取 $P=exp(eta sqrt(L))$，$eta>0$ 为充分小的绝对常数。主弧 $frak(M)$ 是所有既约 $a\/q$、$q<=P$ 周围半径 $P\/X$ 的并。因有理点间距至少为 $P^(-2)$，这些弧最终互不重叠。记其补集为 $frak(m)$，相应的两个积分记作 $Delta_(frak(M))$ 和 $Delta_(frak(m))$。

#hi[*两个关键估计*　下文给出与 $nu,h$ 无关的界。对任意固定 $B_0>0$，
$ integral_(frak(M)) |F| lt.double_(B_0) X L^(-B_0), quad sup_(frak(m)) |F| lt.double X^2 exp(-c sqrt(L)). $
第一项允许逐点使用。第二项还需利用样本和的分散程度。]

#sub[4　次弧上界]
将余数条件用加性特征展开，写 $S(alpha)=sum_(p<=2X)e(p alpha)$，则
$ S_j (alpha)=1/5 sum_(b=0)^4 e(-b j\/5) S(alpha+b\/5). $
对 $alpha in frak(m)$，为每个移位取 Dirichlet 逼近 $a\/q$，令 $Q_0=floor(X\/sqrt(P))$。有 $q<=Q_0$ 且误差至多 $1\/(q Q_0)<=1\/q^2$。若 $q<=sqrt(P)$，移回后分母至多 $5q<=P$，误差至多 $2sqrt(P)\/X<=P\/X$，与次弧矛盾。因此 $sqrt(P)<q<=X\/sqrt(P)$。

用 Vinogradov–Vaughan 估计（#link(pv)[Pintz，式 (3.2)]），对 $sqrt(X)<=y<=2X$，$gamma=alpha+b\/5$，有
$ abs(sum_(n<=y) Lambda(n)e(gamma n)) lt.double (y/sqrt(q)+y^(4/5)+sqrt(y q)) L^4 lt.double X P^(-1/4)L^4. $
剔除素数幂、分部求和去掉对数权，另用平凡界处理 $p<=sqrt(X)$。损失任意固定次对数都可由缩小指数常数吸收。故每个 $S_j$ 在次弧上均为 $O(X exp(-c_1 sqrt(L)))$，得第二个关键估计。另由 Parseval 与 Cauchy–Schwarz，有 $integral_0^1 |F| lt.double X\/L$。
#pagebreak()
#head[主弧上为何会发生抵消][保留可能的例外实零点。主项与主项的乘积相消，例外项与例外项的乘积也相消。]
#sub[5　等差数列中的统一展开]
固定一段主弧 $alpha=a\/q+theta$，$Q=lcm(q,5)<=5P$。由 #link(mv)[Montgomery–Vaughan 第 11 章，推论 11.10、11.15 和 11.20]，存在绝对常数 $b,c_0>0$，对 $sqrt(X)<=y<=2X$、$(u,Q)=1$，可统一写为
$ pi(y;Q,u)=(op("li")(y)-bold(1)_(r divides Q) chi(u)op("li")(y^beta))/phi(Q)+O(X exp(-c_0 sqrt(L))). $
此处只保留导子 $r<=5P$、$1-beta<b\/sqrt(L)$ 的本原实特征 $chi$ 的零点。若不存在，所有含 $chi$ 的项均置零。取 $b$ 小且先限制 $eta$ 的绝对上界，Page 定理保证全体模数中至多有一个这样的本原特征。未保留的次项由 $y^beta <= y exp(-b sqrt(L)\/2)$ 吸收。保留的零点对每个 $r divides Q$ 都落在例外区间内。最后再缩小 $eta$，不改变上述常数。

设 $V_s=integral_(sqrt(X))^(2X) (t^(s-1) e(theta t))\/(ln t) dif t$，其中 $s=1$ 或 $beta$。对既约剩余类求和，定义
$ G_j (xi)=1/phi(Q) sum_(u " mod " Q, (u,Q)=1, u equiv j " (5)") xi(u) e(a u\/q), quad U_j=G_j (1), quad V'_j=bold(1)_(r divides Q) G_j (chi). $
分部求和产生至多 $O(1+X abs(theta))$ 的损失，合并至多 $Q$ 类，$p<=sqrt(X)$ 可平凡处理。因此 $S_j=U_j V_1 - V'_j V_beta + O(P^2 X exp(-c_0 sqrt(L))+sqrt(X))$，没有例外时省略第二项。由于 $t^(s-1)\/(ln t)$ 在积分段上单调且为 $O(1\/L)$，由平凡界与分部积分，$|V_s| lt.double X\/(L(1+X abs(theta)))$。主弧总长度为 $O(P^3\/X)$，各主项至多 $O(X)$，故只要 $5eta<c_0$，乘积中含误差的部分积分后为 $O(X exp(-c_2 sqrt(L)))$。

#sub[6　模 5 的代数结构]
若 $25 divides q$，此处用到的两个局部和均为零。实际上本原二次特征导子的 5 部分至多为 5（模 $5^m$ 约化到模 5 的核为奇数阶）。平移 $u mapsto u+Q\/5$ 保持互素性、余数和特征值，却把相位乘上 $e(a\/5)!=1$。

否则写 $q=d$ 或 $5d$，$(d,5)=1$，于是 $Q=5d$。中国剩余定理把相位分为 $e(v j\/5)e(z u\/d)$，$(z,d)=1$。导子分为 $r=5^sigma r_0$，$sigma in \{0,1\}$，$(5,r_0)=1$。当 $r divides Q$ 时，除去 5 部分的特征记为 $chi_0$，导子为 $r_0$。由此
$ U_j=C e(v j\/5), quad V'_j=D_0 chi_5 (j)^sigma e(v j\/5), $
其中 $C=mu(d)\/phi(5d)$ 来自 Ramanujan 和，$D_0$ 与 $j$ 无关。由于 $1+4=2+3$ 且 $chi_5 (1)chi_5 (4)=chi_5 (2)chi_5 (3)$，两项平方在 $F$ 中精确抵消。仅 $sigma=1$ 时才可能留下混合项。

更具体地，把 $S_j$ 换成上式的主项后，若 $5 divides r$ 且 $r divides Q$，两组的相位乘积均为 1，故 $F$ 的主项恰为
$ 2((C V_1-D_0 V_beta)^2-(C V_1+D_0 V_beta)^2)=-8 C D_0 V_1 V_beta. $
这里的符号来自 $chi_5 (1)=chi_5 (4)=1$ 与 $chi_5 (2)=chi_5 (3)=-1$。若 $r divides.not Q$，例外项直接为零。
#pagebreak()

#head[控制混合项，再用样本和的熵][各主弧上分别取绝对值。可能的例外特征只须在它的导子倍数上累计。]
#sub[7　例外项的代价]
若没有混合项，主弧估计已经成立。其余情形下 $r=5r_0$，$r_0 divides d$。有
$ D_0=1/phi(5d) sum_(u " mod " d, (u,d)=1) chi_0 (u)e(z u\/d), quad |D_0|<=sqrt(r_0)/phi(5d). $
为核实上界，把互素指示展开为 $sum_(m divides gcd(u,d)) mu(m)$。令 $u=m t$，$(m,r_0)>1$ 的项自动消失。其余项中 $r_0 divides d\/m$，按模 $r_0$ 分组后，因 $(z,d)=1$，几何和迫使 $d\/m=r_0$。剩下本原 Gauss 和，其绝对值为 $sqrt(r_0)$。导子为 1 时同样成立。

每段弧上主项的差取绝对值后至多为 $8|C D_0 V_1 V_beta|$，且 $integral |V_1 V_beta| dif theta lt.double X\/L^2$。对每个 $d$ 至多有 $5phi(d)$ 段弧。因此混合项总贡献至多为常数乘
$ X/L^2 sqrt(r_0) sum_(d<=P,r_0 divides d) 1/phi(d) lt.double X/L^2 sqrt(r_0)/phi(r_0) ln(2P). $
这里用 $phi(a b)>=phi(a)phi(b)$ 与 $sum_(j<=P)1\/phi(j) lt.double ln(2P)$，后者可由 $j\/phi(j)=sum_(m divides j)mu(m)^2\/phi(m)$ 展开推出。Siegel 定理给出对每个固定 $epsilon>0$ 都有 $1-beta gt.double_epsilon r^(-epsilon)$。合并 $1-beta < b\/sqrt(L)$，得每个固定 $H>0$ 均有 $r_0 gt.double_H L^H$。用 $phi(r_0) gt.double r_0^(3/4)$，便得第 2 页的任意次对数节省。

#sub[8　转移到任意取样分布]
令 $z_N$ 为模长不超过 1 的相位，使 $z_N Delta_(frak(m))(N)=|Delta_(frak(m))(N)|$，并记 $Z(alpha)=sum_N nu(N)z_N e(-N alpha)$。正交性与三角不等式给出
$ integral_0^1 abs(Z)^(2h) dif alpha <= sum_m (sum_(N_1+dots+N_h=m) product_(j=1)^h nu(N_j))^2=C_h (nu). $
于是由 Hölder 不等式和插值，
$ bb(E)_nu abs(Delta_(frak(m)))<= integral_(frak(m)) |F Z| lt.double (X^2 exp(-c sqrt(L)))^(1/(2h)) (X\/L)^(1-1/(2h)) C_h (nu)^(1/(2h)). $
除以 $M$ 时先用 $M gt.double X\/L^2$，再将主弧逐点界取 $B_0=D+2$，得第 1 页定理。这里的碰撞估计对任意相位成立，因此控制的是绝对偏差的均值，不能靠不同 $N$ 之间正负相消来满足。

#sub[一个直接应用　$N=10m^2$]
均匀取满足 $X<=10m^2<=2X$ 的正整数 $m$，样本数 $H$ 与 $sqrt(X)$ 同阶。取 $h=2$。等和条件可写为 $a^2-c^2=d^2-b^2$。差为零贡献 $H^2$ 个四元组，固定非零差 $k$ 时，由 $(a-c)(a+c)=k$，每侧至多有 $tau(|k|)$ 种选择。这里 $tau$ 为约数个数。因 $tau(n)^2<=tau_4 (n)$，其中 $tau_4$ 计四个正整数的有序乘积分解，逐层求和得 $sum_(n<=X) tau(n)^2 lt.double X L^3$。故 $C_2 (nu) lt.double L^3\/X$，定理适用。
#pagebreak()
#head[应用到极稀疏的指定样本][选取的数可以很少，条件是多次独立抽样的和要足够分散。]
#sub[9　先看例外概率]
固定 $D>0$，令 $cal(B)_D=\{N in cal(N)_X : |Delta(N)|\/M(N)>L^(-D)\}$。主弧取足够大的 $B_0$，使其逐点贡献不超过阈值的一半。对次弧使用第 4 页估计与 Markov 不等式，有
$ nu(cal(B)_D) lt.double_D L^(D+2) (X C_h (nu) exp(-c sqrt(L)))^(1/(2h)). $
同一界适用于 $J_5>L^(-D)$。均匀取样整个 $cal(N)_X$ 并取 $h=1$，得例外数 $lt.double_D X exp(-c_3 sqrt(L))$。这种计数上界本身仍允许某个稀疏样本族全部由例外组成。

#sub[10　显式构造与平移一致性]
取 $h=floor(L^(1/3))$。可任选 $X exp(-L^(1/3))<=U<=X$，令 $Y=(U\/20)^(1/h)\/(2h)$。由 Bertrand 定理，取素数 $Y<p<=2Y$。当 $X$ 充分大时 $p>h$。记 $b=h p$，$[u]_p$ 为 $u$ 模 $p$ 的最小非负余数。对 $0<=a<p$，定义
$ m_a=sum_(j=1)^h [a^j]_p b^(j-1), quad N_a=N_0+10 m_a. $
可取 $N_0=10 ceil(X\/10)$，也可取任意使整组落入 $cal(N)_X$ 的平移起点。因 $10m_a<10b^h<=U\/2$，这样的起点一定存在。样本大小为
$ p=exp((1+o(1)) L^(2/3))=X^(o(1)). $

若两组各 $h$ 个 $N_a$ 的和相同，先消去平移和公因子 10。每位的和至多为 $h(p-1)<b$，没有进位。于是两组各阶幂和在模 $p$ 下相同，阶数从 1 到 $h$。由 Newton 恒等式及 $p>h$，两组的初等对称多项式相同，故其首一根多项式相同，两组下标作为多重集完全一致。于是每个有序元组至多有 $h!$ 个同和元组。

#hi[*推论*　对上述集合的均匀分布，$C_h<=h!\/p^h$，从而 $ln(X C_h)<=ln(X\/U)+ln(20 h!(2h)^h)=O(h ln h)=o(sqrt(L))$。对任意固定 $D>0$，一致于所有允许的平移，有
$ 1/p sum_(a=0)^(p-1) abs(Delta(N_a))/M(N_a) lt.double_D L^(-D), quad 1/p sum_(a=0)^(p-1) J_5 (N_a) lt.double_D L^(-D). $
例外比例至多为 $O_D (exp(-c_4 L^(1/6)))$，其中例外指任一指标超过 $L^(-D)$。]

取 $U=X exp(-L^(1/3))$，整个样本就落在长度为 $o(X)$ 的区间里。这里先固定一个样本族，再对其中的点求平均。平移一致也不能禁止某个点在它所属的每个样本族中都成为例外。
#pagebreak()
#head[复核记录与结论边界][有限测试检查符号、计数和组合构造。渐近结论依赖前五页的论证。]
#sub[11　可复算的有限例子]
取 $h=3$、$p=7$、$b=21$、$X=N_0=20b^3=185220$。此处手选小参数演示第 5 页的构造，未按渐近公式指定 $h$。七个数的三重和有 84 个不同的多重集取值。碰撞概率约为 0.013982，小于 $3!\/7^3 approx 0.017493$。

#block(width:100%,above:5pt,below:8pt)[
#set text(font:sans,size:9.3pt)
#table(columns:(.55fr,1.5fr,1fr,1fr,1fr),align:(center,right,right,right,right),
inset:(x:7pt,y:5pt),stroke:none,fill:(x,y)=>if y==0 {ink} else if calc.odd(y) {rgb("#eff6f6")} else {white},
..([a],[偶数 N],[A 组],[B 组],[A − B],
[0],[185,220],[3,136],[3,218],[−82],
[1],[189,850],[1,380],[1,362],[18],
[2],[190,490],[1,392],[1,428],[−36],
[3],[212,130],[2,916],[3,016],[−100],
[4],[190,090],[1,344],[1,354],[−10],
[5],[212,570],[1,526],[1,502],[24],
[6],[211,950],[2,962],[3,030],[−68]).enumerate().map(((i,v))=>if i < 5 {text(fill:white,weight:"bold")[#v]} else {v}),table.hline(stroke:.5pt+rule))]
随附的 #raw("check_mod5.py") 使用 Python 标准库，逐一核对了 20 至 10000 间的 999 个 10 的倍数，并对 $q<=100$ 的 16,804 组相位与实特征做了数值检验。其中 5,150 组的混合项非零。另对 $(h,p)=(2,11),(3,7),(4,11),(5,13)$ 穷举了多重集和。

#sub[12　逐点问题仍缺什么]
若 $nu$ 集中在一个指定偶数上，$C_h=1$。第 4 页次弧估计中的 $X exp(-c sqrt(L))$ 趋于无穷，增大 $h$ 也不能得到趋零界。要证明逐点抵消，需要对单个傅里叶系数利用额外的相位抵消，或证明单点异常必然影响足够分散的一组目标。本文没有证明这两件事。

即使 $Delta=o(M)$，两组也可能同时为空。只有在 $T gt.double M$ 的序列上才能由此断言 $A\/T -> 1\/2$。本文没有建立新的哥德巴赫表示数下界。

#hi[*熵方法的作用*　主弧抵消来自模 5 的算术结构。样本和的碰撞熵决定了次弧估计能否转移到特定的稀疏集合。原稿的通道相对熵给出可以直接解释的统计量。三者的作用各有区别。]

#sub[13　依据与可核查位置]
#sm[
#link(mv)[H. L. Montgomery 与 R. C. Vaughan，《Multiplicative Number Theory I》第 11 章]，推论 11.10、11.15、11.20。用于实零点的唯一性、距 1 的下界和等差数列素数计数。#linebreak()
#link(pv)[J. Pintz，On a conjecture of Descartes，式 (3.2)]，次弧指数和界。#link(lic)[J. D. Lichtman，定理 1.2]，用于第 1 页的 $T=O(M)$。#linebreak()
#link(sal)[J. Salmensuu，定理 1.4] 提供等差数列平均结果作对照。#link("https://peabrane.github.io/files/prime-pair-digits.html")[Y. R. Pei，Prime sums and differences on adaptive digit sets] 讨论稀疏目标和加法能量。本文未使用后者依赖的例外集估计。]
