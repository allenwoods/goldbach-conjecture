"""论文第 6.5 节的表：按 Hardy–Littlewood 猜想 F 检验三个二次多项式上的素数个数（n ≤ 10⁶）。

用法：python3 paper/ulam_check.py （需要 numpy，约 1 分钟）
输出每个多项式的局部因子之积 C、实际素数个数、猜想 F 的预测 C·Σ 1/ln f(n)、比值，以及不看余数的朴素预测 Σ 1/ln f(n)。
"""
import math, numpy as np
X=10**6
def sieve(n):
    s=np.ones(n+1,bool);s[:2]=0
    for i in range(2,int(n**.5)+1):
        if s[i]: s[i*i::i]=0
    return s
P=np.nonzero(sieve(2*10**6))[0]
def isprime(m):
    if m<2: return False
    for p in (2,3,5,7,11,13,17,19,23,29,31,37):
        if m%p==0: return m==p
    d=m-1;s=0
    while d%2==0: d//=2;s+=1
    for a in (2,3,5,7,11,13,17,19,23,29,31,37):
        x=pow(a,d,m)
        if x in(1,m-1): continue
        for _ in range(s-1):
            x=x*x%m
            if x==m-1: break
        else: return False
    return True
def C(f):
    c=1.0
    for p in P:
        p=int(p); w=sum(1 for r in range(p) if f(r)%p==0) if p<2000 else None
        if w is None:
            # use Legendre symbol of discriminant for quadratics
            w=W(p)
        c*= (1-w/p)/(1-1/p)
    return c
for name,f,disc in [("n^2+n+41",lambda n:n*n+n+41,-163),("n^2+1",lambda n:n*n+1,-4),("n^2+n+1",lambda n:n*n+n+1,-3)]:
    def W(p,disc=disc): 
        l=pow(disc%p,(p-1)//2,p); return 1+(1 if l==1 else (-1 if l==p-1 else 0))
    globals()['W']=W
    c=C(f)
    cnt=sum(1 for n in range(1,X+1) if isprime(f(n)))
    pred=c*sum(1/math.log(f(n)) for n in range(1,X+1))
    rand=sum(1/math.log(f(n)) for n in range(1,X+1))
    print(name,"C=%.4f"%c,"actual",cnt,"ConjF",round(pred),"ratio %.4f"%(cnt/pred),"naive",round(rand))
