"""Independent finite checks for the mod 5 Goldbach note. Python 3.10+, standard library.
These tests concern identities and finite samples, not the asymptotic estimates.
Run with python3 check_mod5.py (do not use -O).
"""
from cmath import exp, pi
from collections import Counter
from itertools import combinations_with_replacement, product
from math import gcd, lcm, log, isqrt, comb, factorial, sqrt
from functools import lru_cache

def require(test):
    if not test:
        raise AssertionError("finite identity failed")

def primes(n):
    v = bytearray([1]) * (n + 1)
    v[:2] = b'\0\0'
    for i in range(2, isqrt(n)+1):
        if v[i]:
            v[i*i::i] = bytes((n-i*i)//i+1)
    return v

def channel(j):
    return (0,1,-1,-1,1)[j % 5]

def direct(n, mask):
    a = b = 0
    for p in range(2,n-1):
        if mask[p] and mask[n-p]:
            if channel(p) == 1:
                a += 1
            elif channel(p) == -1:
                b += 1
    return a,b

def finite_pairs():
    # Expand 2(S1 S4 - S2 S3) by integer convolution, no floating-point FFT.
    limit = 10000
    mask = primes(limit)
    groups = [[p for p in range(2,limit+1) if mask[p] and p%5==j]
              for j in range(5)]
    c = Counter()
    for j in (1,2):
        for p,q in product(groups[j], groups[5-j]):
            c[p+q] += 2*channel(j)
    for n in range(20,limit+1,10):
        a,b = direct(n,mask)
        t = a+b
        require(c[n] == a-b)
        if t:
            tj = sum(k*log(2*k/t) for k in (a,b) if k)
            require((a-b)**2/(2*t)-1e-9 <= tj <= (a-b)**2/t+1e-9)
    require(direct(110,mask) == (2,10))
    print("Coefficient and entropy bounds:",limit//10-1,"targets")

@lru_cache(None)
def factor_odd_primes(d):
    return [j for j in range(3,d+1,2) if d%j==0 and
            all(j%k for k in range(2,isqrt(j)+1))]

def real_character(odd, two, u):
    if gcd(two*odd,u)>1:
        return 0
    c = 1
    if two == 4:
        c *= 1 if u%4==1 else -1
    if two == 8:
        c *= 1 if u%8 in (1,7) else -1
    for p in factor_odd_primes(odd):
        c *= 1 if pow(u%p,(p-1)//2,p)==1 else -1
    return c

def local_factors():
    # Test a family of primitive real characters (one of the two choices mod 8).
    tested = mixed = 0
    for q in range(1,101):
        Q=lcm(q,5)
        units=[u for u in range(Q) if gcd(u,Q)==1]
        odd_parts=[d for d in range(1,Q+1,2) if Q%d==0 and
                   all(d%(p*p) for p in factor_odd_primes(d))]
        for a in range(q):
            if gcd(a,q)!=1:
                continue
            phases={u:exp(2j*pi*((a*u)%q)/q) for u in units}
            def g(odd,two):
                v=[0j]*5
                for u in units:
                    v[u%5]+=real_character(odd,two,u)*phases[u]
                return v
            U=g(1,1)  # No division by phi(Q) in this test.
            for d,two in product(odd_parts,(1,4,8)):
                r=d*two
                if Q%r:
                    continue
                V=g(d,two)
                check=1e-7
                for w in (U,V):
                    require(abs(w[1]*w[4]-w[2]*w[3])<check)
                    if q%25==0:
                        require(max(map(abs,w))<check)
                r0=r//5 if r%5==0 else r
                require(max(map(abs,V))<=sqrt(r0)+check)
                cross=U[1]*V[4]+U[4]*V[1]-U[2]*V[3]-U[3]*V[2]
                if r%5:
                    require(abs(cross)<check)
                if abs(cross)>check:
                    mixed+=1
                tested+=1
    require(mixed>0)
    print("CRT/character tests:",tested,"nonzero mixed terms:",mixed)

def offsets(h,p):
    require(p>h and primes(p)[p])
    base=h*p
    return [sum(pow(a,j,p)*base**(j-1) for j in range(1,h+1)) for a in range(p)]

def sparse_sets():
    for h,p in ((2,11),(3,7),(4,11),(5,13)):
        values=offsets(h,p)
        counter=Counter()
        for xs in combinations_with_replacement(values,h):
            mult=factorial(h)
            for k in Counter(xs).values():
                mult//=factorial(k)
            counter[sum(xs)] += mult
        incidences=sum(c*c for c in counter.values())
        require(len(counter)==comb(p+h-1,h))
        require(sum(counter.values()) == p**h)
        require(incidences <= factorial(h)*p**h)
        print("h =",h,"p =",p,"distinct multiset sums =",len(counter),
              "collision probability =",f"{incidences/p**(2*h):.8f}",
              "bound =",f"{factorial(h)/p**h:.8f}")
    # Concrete finite illustration, with the prime and base chosen by hand.
    h,p=3,7
    X=20*(h*p)**h
    mask=primes(2*X)
    for a,b in enumerate(offsets(h,p)):
        n=X+10*b
        require(X<=n<=2*X and n%10==0)
        A,B=direct(n,mask)
        print("a, N, A, B, Delta =",a,n,A,B,A-B)

if __name__=="__main__":
    finite_pairs()
    local_factors()
    sparse_sets()
