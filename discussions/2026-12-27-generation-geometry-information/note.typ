#set document(title:"从素数生成到镜像配对", author:"OpenAI")
#let ink=rgb("#162f46")
#let teal=rgb("#006c69")
#let light=rgb("#edf6f4")
#let dim=rgb("#485f73")
#let rule=rgb("#c4d4d6")
#let fontset=("New Computer Modern","Noto Serif CJK SC")
#let sans=("Inter","Noto Sans CJK SC")
#set page(paper:"a4",margin:(x:20mm,top:22mm,bottom:22mm),
  header: [#set text(font:sans,size:8.4pt,fill:teal,weight:"bold")
    GOLDBACH  /  MATHEMATICAL NOTE #h(1fr) 生成 · 几何 · 信息
    #v(3pt)#line(length:100%,stroke:.6pt+teal)],
  footer: [#line(length:100%,stroke:.5pt+rule)
    #v(3pt)#set text(font:sans,size:8pt,fill:dim)
    allenwoods/goldbach-conjecture   ·   附录 H 与 PR 7 研读笔记   ·   2026-12-27
    #h(1fr)#context counter(page).display("1")  /  5])
#set text(font:fontset,lang:"zh",region:"cn",size:11.4pt,fill:ink)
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
#let git="https://github.com/allenwoods/goldbach-conjecture/"
#let ha=git+"blob/90690bddaa4e49c0e4dcfe7abb03413b4d114e57/paper/extremely-stupid-proof.typ#L1004-L1022"
#let ll="https://mrc.sdu.edu.cn/__local/6/14/8E/28753731EE31D7635BAF60732C2_0C644604_2CE958.pdf"
#let pageA="https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/15.0_pp_358_396_Primes_in_arithmetic_progressions_II.pdf"
#let pintz="https://real.mtak.hu/164172/1/PJ_DESCARTES_Conjecture1109.pdf"
#head[从素数生成到镜像配对][同一个数论问题可以精确写成几何、概率和频域中的量。关键在于哪些变换产生了额外的约束。]
#sub[1　素数坐标的高度怎样成为自信息]
按 #link(ha)[附录 H.3]，将前 $k$ 个素数生成的正整数集记作 $S_k$，其中包括空积 1。第一个不在这个集合中的正整数就是 $p_(k+1)$。这是因为若最小遗漏数为合数，它的真因子都更小，已经能生成它。写
$ n=product_(j<=k) p_j^(a_j), quad H(a)=sum_(j<=k) a_j ln p_j=ln n, quad norm(a)_1=Omega(n). $
坐标加法对应整数乘法。高度 $H$ 给出整数的次序，范数则计算含重数的素因子个数。两者不同，例如 $8<11$，但 $Omega(8)>Omega(11)$。

在这个有限维的非负整数格点集上，取参数 $s>0$，以高度定义概率
$ P_(k,s)(n)=n^(-s)\/Z_k (s), quad Z_k (s)=sum_(n in S_k) n^(-s)=product_(j<=k)(1-p_j^(-s))^(-1). $
乘积展开说明各指数独立且服从几何分布。取 $s=1$，就有 $P_(k,1)(p_j divides n)=1\/p_j$。所以 $ln p_j$ 确实是“被 $p_j$ 整除”这一事件的自信息。若放开全部素数，$s=1$ 的配分函数发散，不能由此定义正整数上的均匀概率。

#hi[*把加入一个新坐标的代价算出来*　将旧分布放在新坐标为 0 的层上，则
$ D(P_(k,s)||P_(k+1,s))=-ln(1-p_(k+1)^(-s)). $
因为旧层上两分布之比恒为 $Z_(k+1) (s)\/Z_k (s)$。新素数的大小精确决定了扩维前后的相对熵。]

#sub[2　未覆盖部分的概率如何决定下一个素数]
令 $s>1$、$P_s (n)=n^(-s)\/zeta(s)$，则 $P_(k,s)$ 是 $P_s$ 限制到 $S_k$ 后再归一化的分布。于是
$ D(P_(k,s)||P_s)=sum_(j>k)-ln(1-p_j^(-s)) tilde p_(k+1)^(-s) quad (s->infinity). $
固定 $k$ 时，除第一项外，其余项至多为常数乘 $sum_(n>p_(k+1)) n^(-s)=o(p_(k+1)^(-s))$，由积分比较即得。因此 $-s^(-1)ln D(P_(k,s)||P_s)$ 趋向 $ln p_(k+1)$。这是一条等价表达，并未给出更快的素数生成算法。
#sub[直接看前三根坐标轴]
只用 2 与 3 可以覆盖 $1,2,3,4,6,8,9,12,dots$，第一个空缺是 5。加入 5 后，在 $s=1$ 的新分布下，旧层占 $4\/5$，新出现的全部格点占 $1\/5$。相对熵是 $ln(5\/4)$，而命中新增部分的自信息是 $ln 5$。它们都由同一根轴决定，含义和数值却不同。

#sm[本笔记是研读原稿后的推导草稿，未作学术优先权认定、同行评议或形式化验证。第 3–4 页给出无条件邻域均值估计，第 5 页讨论从平均到逐点的障碍。]
#pagebreak()

#head[同一组配对，三种精确表示][第一种沿单位圆筛出和，第二种按反射的奇偶性分解，第三种比较两个概率分布。]
#sub[3　圆法如何读出一个整数]
记 $e(t)=exp(2 pi i t)$。将实值非负权 $f$ 放在 $1<=n<N$ 上，令 $S_f (alpha)=sum_n f(n)e(n alpha)$。展开平方后，每对数 $n,m$ 带来一项 $e((n+m-N)alpha)$。其在单位圆上积分，恰好在 $n+m=N$ 时为 1，其他时候为 0。故
$ C_N(f):=sum_n f(n)f(N-n)=integral_0^1 S_f (alpha)^2 e(-N alpha) dif alpha. $
例如 $N=10$，素数指标给出 $3+7,5+5,7+3$ 三个有序表示。平方提取和，模平方则提取差。圆法进一步把积分拆成小分母有理数附近的主弧与其补集即次弧，分别估计。这里的“圆”指相位 $e(alpha)$ 走过的单位圆，与 H.3 中素数所在的第一个球面是两个空间。
#sm[原稿 H.3 有两处可以再收紧。次弧也包含大分母有理数。若计数为零，次弧积分恰好是主弧积分的相反数。将后者换成预测主项时，要同时保留主弧近似的误差。]

#sub[4　奇特征所见的镜像差，与概率重叠完全等价]
现令 $f$ 仅在模 $N$ 的单位群上可能非零，$R f(n)=f(N-n)$，$P_-=(I-R)\/2$。这是投到反射奇子空间的正交投影。用乘法特征作基，该子空间由 $chi(-1)=-1$ 的特征张成。令 $Z=sum f(n)^2>0$，$P(n)=f(n)^2\/Z$，$P^R (n)=P(N-n)$。则
#hi[$ C_N(f)/Z=1-2 norm(P_- f)_2^2/Z=sum_n sqrt(P(n)P^R (n))=exp(-D_(1/2) (P||P^R)\/2). $]
第一步展开平方，中间一步用 $f>=0$，最后是半阶 Rényi 散度的定义。若支撑互不重叠，散度为正无穷。#link(ll+"#page=5")[Li、Liu 第 2.1 节] 使用了这种有限投影，并针对特定的平滑权构造额外的解析算子。有限恒等式本身无须广义黎曼猜想（GRH）。

例如取 $N=40$，让 $f$ 指示小于 40 且与 40 互素的素数，共有 10 个。配对为 $3+37,11+29,17+23$ 及其反序，故镜像重叠为 $6\/10$。第 3 页的模 5 计数则给出 $A=2,B=4$。前者衡量配对总量，后者比较配对内部的分布。

#sub[5　用素数坐标定义一族连续变化的权重]
在 $2<=n<=N-2$、$(n,N)=1$ 上取 $f_t (n)=exp(-t(Omega(n)-1))$，其他处为零。此时两侧素因子坐标的支撑不交，因此 $Omega(n)+Omega(N-n)$ 恰好等于两向量的 $ell^1$ 距离。对固定充分大偶数，$Z$ 趋于该集合内素数的个数，由有限和中最小指数项占优，
$ lim_(t->infinity) frac(D_(1/2) (P_t||P_t^R), 2t)=min_n (Omega(n)+Omega(N-n)-2). $
最小值只取上面的允许集合。由 #link("https://arxiv.org/pdf/0709.3764#page=1")[陈氏定理的计数形式，见 Wu 式 (1.3)]，有 $gt.double N\/ln^2 N$ 个素数加至多两个素因子的表示，剔除整除 $N$ 的素数及余项 1 只损失 $O(ln N)$ 项。故极限只能是 0 或 1。前者等价于有不同素数的表示。普通计数还须另加对角项，当 $N\/2$ 为素数时加 1。
#pagebreak()

#head[对任意中心成立的稀疏邻域估计][把 PR 7 的碰撞熵用于素数平方步长，同时估计通道差和表示总数。这里的无条件推导不依赖谱假设。]
#sub[6　取样与结论]
沿用 #link(git+"blob/6a401209957db406904f97281af434dc45387b16/paper/mod5-entropy/note.typ")[PR 7] 的有序计数。$10 divides m, m>10$ 时，按第一项模 5 为 $plus.minus 1$ 或 $plus.minus 2$ 分成两组 $A(m), B(m)$。设 $T=A+B, Delta=A-B$。定义 $b=abs(Delta)\/T$（当 $T>0$），另规定 $T=0$ 时 $b=1$，把没有表示也算作一次失败。PR 7 的 $J_5$ 在无表示时为 0，两者有意不同。

固定 $beta>0$，取充分大且能被 10 整除的 $N$，置 $L=ln N, Y=sqrt(N)\/L^beta$。在 $Y<p<=2Y$ 的 $K asymp Y\/L$ 个素数上均匀取样，令 $m_p=N+10p^2 in [N,2N]$。步长的素因子向量为 $bold(e)_2+bold(e)_5+2bold(e)_p$，其中下标指素数。这是步长的坐标，不能当成两个端点的坐标差。
#hi[*命题*　对每个固定 $D>0$，以下估计对中心 $N$ 一致成立
$ bb(E)_p b(m_p)+bb(E)_p frac(abs(Delta(m_p)),N\/L^2) lt.double_(beta,D) L^(-D). $
存在绝对常数 $c>0$，使 $T(m_p)<c N\/L^2$ 或 $b(m_p)>L^(-D)$ 的样本比例为 $O_(beta,D)(L^(-D))$。]
这一步把绝对差的均值估计推进到按真实表示总数归一化的比例。还可用 PR 7 的 $M(m) gt.double N\/L^2$ 推出其 $J_5$ 的同阶均值界，因为 $J_5<=abs(Delta)\/M$。

#sm[有限复核　取 $N=10^6,beta=1$，区间内有 14 个素数。用埃氏筛逐个枚举，最小的 $T$ 为 11 460，$b$ 的均值约为 0.005153。这个算例只用于核对定义，不能验证渐近估计。]
#sub[7　碰撞熵给出了什么]
记 $nu$ 为 $m_p$ 的分布。独立取四次样本，两两之和相等的概率为 $C_2$。约去共同平移和公因子，碰撞恰好等价于 $p_1^2-p_3^2=p_4^2-p_2^2=k$。零差有 $K^2$ 种选择，非零差固定时，每对至多有 $tau(abs(k))$ 种选择，因为平方差可分解。因此
$ C_2 <= frac(K^2+2 sum_(1<=k<=4Y^2) tau(k)^2,K^4) lt.double L^7/Y^2 = L^(7+2beta)/N. $
这里 $tau$ 是约数个数。逐个素数幂可验 $tau^2<=tau_4$，而四个正整数乘积不超过 $x$ 的组数至多为 $x(1+ln x)^3$。因此两样本之和的二阶 Rényi 熵至少为 $ln N-(7+2beta)ln L-O(1)$。
#sub[8　圆法中的两个目标]
令 $S=sum_(r<=2N) e(r alpha)$ 只对素数求和，$S_j$ 再限 $r equiv j$（模 5）。由第 2 页的正交性，$F_T=S^2$ 与 $F_Delta=2(S_1 S_4-S_2 S_3)$ 在 $m_p$ 处的傅里叶系数分别为 $T,Delta$。以下 $F$ 可指其中任一个。取 $P=L^C$，主弧是所有既约 $a\/q$、$q<=P$ 周围半径 $P\/N$ 的圆弧。它们最终不交，总长度为 $O(P^3\/N)$。其补集记为 $frak(m)$。

#sub[9　次弧估计中熵的作用]
记 $E_F (m)=integral_(frak(m)) F(alpha)e(-m alpha)dif alpha$，选模为 1 的 $z_m$ 使 $z_m E_F (m)=abs(E_F (m))$。令 $W=sum_m nu(m)z_m e(-m alpha)$，展开四次方、再用正交性即得 $integral |W|^4<=C_2$。由 Parseval 和 Cauchy–Schwarz，$norm(F)_1 lt.double N\/L$。再由 Hölder 不等式，
$ bb(E)_nu abs(E_F (m))<= (sup_(frak(m)) abs(F))^(1/4) norm(F)_1^(3/4) C_2^(1/4). $
#pagebreak()
#head[如何保证总数足够大][次弧误差只在样本均值下小。主弧上两个通道的主项抵消，同时总数的主项有一致正下界。]
#sub[10　完成次弧估计]
给定任意 $A>0$，下文选足够大的 $C=C(A,beta)$。由加性特征展开，$S_j=1/5 sum_(b=0)^4 e(-b j\/5) S(alpha+b\/5)$。在次弧上令 $gamma=alpha+b\/5$，以 $Q_0=floor(N\/sqrt(P))$ 作 Dirichlet 逼近，得既约 $a\/q$，$q<=Q_0$，误差不超过 $1\/(q Q_0)<=1\/q^2$。若 $q<=sqrt(P)$，移回后分母至多 $5sqrt(P)<=P$，误差至多 $2sqrt(P)\/N$，矛盾。由 #link(pintz+"#page=7")[Vaughan 估计，见 Pintz 式 (3.2)]，$sqrt(N)<=y<=2N$ 时
$ abs(sum_(n<=y) Lambda(n)e(gamma n)) lt.double (y/sqrt(q)+y^(4/5)+sqrt(y q)) L^4 lt.double N P^(-1/4) L^4. $
去掉高次素数幂和小于 $sqrt(N)$ 的项只损失 $O(sqrt(N)L^2)$，再分部求和去掉对数权。于是 $sup_(frak(m)) abs(F) lt.double N^2 P^(-1/2) L^8$。代入第 9 节，得 $bb(E)_nu abs(E_F (m)) lt.double_(A,beta) N L^(-A)$。

#sub[11　主弧的相位与总数]
写 $alpha=a\/q+theta$，$Q=lcm(q,5)$，$V(theta)=integral_(sqrt(N))^(2N) e(theta t)\/(ln t) dif t$。由 #link(pageA+"#page=24")[Siegel–Walfisz 定理] 和分部求和，对任意固定 $H$，$S,S_j$ 分别等于 $mu(q)V\/phi(q), G_j V$ 加 $O_(C,H)(N L^(-H))$。对剩余类求和与估计相位变化只损失固定次对数，可先提高所用误差的指数。这里
$ G_j=frac(1,phi(Q)) sum_(u " mod " Q, (u,Q)=1, u equiv j " (5)") e(a u\/q). $
若 $25 divides q$，平移 $u mapsto u+Q\/5$ 保持求和集合，相位乘 $e(a\/5)!=1$，得 $G_j=0$。否则 $q=d$ 或 $5d$，$5 divides.not d$，由中国剩余定理有 $G_j=g e(v j\/5)$，$g,v$ 与 $j$ 无关。故 $G_1G_4=G_2G_3$。取 $H>A+3C+3$，通道差的主弧积分为 $O_(A,beta)(N L^(-A))$。

由分部积分，$abs(V)lt.double N\/(L(1+N abs(theta)))$。将每段的 $V^2$ 积分延至实轴，尾部总损失至多为常数乘 $N\/(P L^2)sum_(q<=P)1\/phi(q) lt.double N ln(2P)\/(P L^2)$。总数的主弧项因而等于
$ I(m) sum_(q<=P) frac(mu(q)^2 c_q (m),phi(q)^2)+O_(A,beta)(N L^(-A)), quad I(m)=integral_(bb(R)) V(theta)^2 e(-m theta) dif theta. $
此处 $c_q$ 是 Ramanujan 和。连续卷积限于 $[m\/3,2m\/3]$ 即得 $I(m) gt.double N\/L^2$。对无平方因子的 $q$，分出整除 $m$ 的素因子之积 $a$，令 $q=a b$。利用 $c_ell (m)$ 在 $ell divides m$ 时为 $ell-1$，否则为 $-1$（$ell$ 为素数），有限和变为
$ sum_(a divides m,a<=P) frac(mu(a)^2,phi(a)) sum_(b<=P\/a,(b,m)=1) frac(mu(b),phi(b)^2). $
因 $m$ 为偶数，内和至少为 $2-product_(ell>2)(1+(ell-1)^(-2))>=2-exp(pi^2\/24)>0$（乘积只取奇素数）。这是因为 $b=1$ 贡献 1，其他项按绝对值估计，且 $sum_(j>=1)(2j)^(-2)=pi^2\/24$。外和只保留 $a=1$ 即可。

用第 10 节和 Markov 不等式，$T<c N\/L^2$ 的比例为 $O_(A,beta)(L^(2-A))$。其余处 $b<=abs(Delta)L^2\/(c N)$，例外处 $b<=1$。取 $A>2D+3$，对 $b$ 再用 Markov 不等式即得第 6 节。 $square$
#sm[本证明只需任意固定次对数节省。使用 Siegel–Walfisz 定理导致常数不保证有效。]
#pagebreak()
#head[从邻域回到中心，还缺什么][一个可以证伪的传播条件，以及三个能分别检验生成、几何和信息关系的开放问题。]
#sub[12　把 H.4 的抗尖峰要求量化]
对第 6 节的同一取样，令 $V_N=bb(E)_p abs(b(N)-b(m_p))$。由反三角不等式，
$ abs(V_N-b(N))<=bb(E)_p b(m_p) lt.double_(beta,D) L^(-D). $
因此若某处 $b(N)>=epsilon$，就必有 $V_N>=epsilon-o(1)$。若要证明 $b(N)->0$，只需独立证明任一固定高度的异常会传播给足够多的邻点。一个具体的充分条件如下。
#hi[对每个 $epsilon>0$，存在固定的 $a>0$，使所有足够大的中心一旦满足 $b(N)>=epsilon$，就至少有 $L^(-a)$ 比例的样本满足 $b(m_p)>=epsilon\/2$。]
取 $D>a$，这与第 6 节矛盾。传播条件尚未证明。相同推理也适用于较弱的 $abs(Delta(m))\/M(m)$，后者可忽略零表示。对任意函数，单点取 1、其余全为 0 就能使中心与邻域完全脱钩。要排除这种现象，必须用上素数的额外性质。

#sm[旁证与限制　#link("https://mrc.sdu.edu.cn/english/info/1018/1514.htm")[山东大学原版] 以算子范数控制指定方向的二次型。#link("https://hexagonmath.org/pdf/2611.00788")[Yilin Liu 的预印本] 在 Dirichlet GRH 下反驳较强的 R。#link("https://hexagonmath.org/2612.01076v1")[Li 与 Liu 的 12 月 10 日版本] 使用 GRH 与 S。R 的问题不能推出 S 为假，也不能否定有限投影恒等式。]

#sub[13　三个能检验这一视角的开放问题]
*数学　#link("https://arxiv.org/abs/2612.41089")[Furstenberg 的乘 2、乘 3 测度猜想]* \
前两根坐标轴产生 $x mapsto 2^a 3^b x mod 1$。圆上的无原子概率若同时在两种变换下不变，是否必为均匀测度？在联合遍历且至少一个变换有正熵时，Rudolph–Johnson 定理已给出肯定答案。零熵情形最值得关注。这是动力系统的熵。

*物理　#link("https://arxiv.org/abs/2607.02216")[二维扩散限制凝聚的生长指数]* \
从远处来的随机游走粒子附着在团簇上。团簇形状决定各处被击中的概率 $u_i$，概率又影响下一步的形状。如何从该规则严格推出经典平面模型的分形标度？可以考察三阶 Rényi 熵 $-1/2 ln sum_i u_i^3$ 随团簇半径的变化。

*理论计算机　#link("https://teorth.github.io/optimizationproblems/constants/71a.html")[傅里叶熵与影响量猜想]* \
前 $k$ 个素数之积的约数构成布尔立方体。乘入或除去某个素数相当于翻转一位。对取值 $plus.minus 1$ 的布尔函数 $f$，令 $I(f)$ 为各位翻转使输出改变的概率之和，输入均匀分布。是否有普适常数 $C$ 使平方傅里叶系数分布的 Shannon 熵 $H(hat(f)^2)<=C I(f)$？

#sub[14　一个可证明的跨领域例子]
固定 $k>=3$，记 $Q$ 为前 $k$ 个素数之积，取 $N=2Q+10n$，对 $d divides Q$ 定义 $f_n (d)=(-1)^(Omega(N-d))$。用 $bb(E)_X$ 表示对 $1<=n<=X$ 按 $1\/n$ 归一化取均值。对不同约数 $d,d'$，由 #link("https://arxiv.org/abs/1509.05422")[Tao 的对数平均两点 Chowla 定理]，$bb(E)_X [ f_n (d) f_n (d') ] -> 0$。故展开每个归一化 Walsh 系数的平方，只有 $2^k$ 个对角项保留。对任意坐标子集 $U$，
$ bb(E)_X [ hat(f_n) (U)^2 ] -> 4^(-k) 2^k = 2^(-k), quad bb(E)_X [ I(f_n) ] -> k\/2. $
第二式用 $I(f)=sum_U abs(U)hat(f)(U)^2$。仅凭平均谱均匀，推不出个体的熵高。举例说，均匀随机选择一个 Walsh 特征，每次谱都集中于单点，熵为零，平均谱却也均匀。这里固定维数再取极限，未得到随维数一致的结论。
