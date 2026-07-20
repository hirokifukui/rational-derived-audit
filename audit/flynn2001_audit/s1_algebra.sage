# 段2 検算: 式(1.1) 判別式条件、(1.2) 変換、(1.3) covering、§2 恒等式(2.9)
print("="*60)
print("(1.1) q(x)=x^3(x-1)(x-a) の三判別式条件")
print("="*60)
R.<x,a> = QQ[]
q = x^3*(x-1)*(x-a)
q1 = diff(q,x)
q2 = diff(q,x,2)
q3 = diff(q,x,3)
print("q   =", q)
print("q'  =", q1)
print("q'' =", q2)
print("q'''=", q3)

# q''' は x の二次式。q''/x, q'/x^2 は二次式のはず(定数項/低次項の割り切れ確認)
# a を記号として x のみの多項式環で扱う
Ra.<A> = QQ[]
Rax.<xx> = Ra.fraction_field()[]
qq = xx^3*(xx-1)*(xx-A)
d1 = diff(qq,xx)      # q'
d2 = diff(qq,xx,2)    # q''
d3 = diff(qq,xx,3)    # q'''

# q'''(x): 二次式
print("\nq''' =", d3)
# q''(x)/x : q'' を x で割る
d2_over_x = d2 // xx
rem2 = d2 - d2_over_x*xx
print("q''/x =", d2_over_x, " (余り:", rem2, ")")
# q'(x)/x^2
d1_over_x2 = d1 // xx^2
rem1 = d1 - d1_over_x2*xx^2
print("q'/x^2 =", d1_over_x2, " (余り:", rem1, ")")

def disc_quad(poly):
    # poly = c2 x^2 + c1 x + c0  -> disc = c1^2 - 4 c2 c0
    c = poly.list()
    c0 = c[0] if len(c)>0 else 0
    c1 = c[1] if len(c)>1 else 0
    c2 = c[2] if len(c)>2 else 0
    return c1^2 - 4*c2*c0, (c2,c1,c0)

disc3, coef3 = disc_quad(d3)
disc2, coef2 = disc_quad(d2_over_x)
disc1, coef1 = disc_quad(d1_over_x2)
print("\ndisc(q''')       =", disc3.factor() if disc3 !=0 else disc3, " coeffs=",coef3)
print("disc(q''/x)      =", disc2.factor() if disc2 !=0 else disc2, " coeffs=",coef2)
print("disc(q'/x^2)     =", disc1.factor() if disc1 !=0 else disc1, " coeffs=",coef1)
print("\n主張 (1.1): b1^2=4a^2-2a+4, b2^2=9a^2-12a+9, b3^2=4a^2-7a+4")
print("disc(q''') が平方 <=> ", disc3, "  == const*(9A^2-12A+9)?  9A^2-12A+9 =",9*A^2-12*A+9)
print("disc(q''/x) が平方 <=>", disc2)
print("disc(q'/x^2) が平方 <=>", disc1)
