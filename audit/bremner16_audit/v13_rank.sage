K.<i3> = NumberField(x^2+3)
# affine curve (Z=1, X=i3): Y^3(9W^2-1)^2 + 12 i3 (1+3W^2)^3 = 0
Rw.<W,Yv> = K[]
C = Yv^3*(9*W^2-1)^2 + 12*i3*(1+3*W^2)^3
try:
    Cur = Curve(C)
    print("geometric genus:", Cur.genus())
except Exception as e:
    print("genus err:", e)
# Try building plane curve and Weierstrass model
P2.<Xp,Yp,Zp> = ProjectiveSpace(K,2)
# homogenize degree 7 form (in Y,Z,W with X=i3 Z): use the cubic factor found earlier
Fh = Yp^3*Zp^4 + 12*i3*Zp^7 - 18*Yp^3*Zp^2*Xp^2 + 108*i3*Zp^5*Xp^2 + 81*Yp^3*Xp^4 + 324*i3*Zp^3*Xp^4 + 324*i3*Zp*Xp^6
# here I map W->Xp, Z->Zp, Y->Yp
try:
    PC = Curve(Fh, P2)
    print("plane curve geometric genus:", PC.genus())
except Exception as e:
    print("plane genus err:", repr(e)[:200])
