var('a h')
Fh.<H> = FunctionField(QQ)
sv = H*(3*H+4); tv = 2*(H+1)*(5*H+3); uv = 2*H*(H+3)*(H+5)*(3*H+4)/(4*H+9)
D = sv^2+tv^2+uv^2-sv*tv-sv*uv-tv*uv
Dclaim = 3*(12*H^8+120*H^7+718*H^6+2736*H^5+6207*H^4+8208*H^3+6462*H^2+3240*H+972)
ratio = D/Dclaim
print("D/Dclaim =", ratio.factor())
print("is D/Dclaim a square in Q(h)?:", ratio.is_square())
print()
print("--- Shioda points recheck (numeric at several a) ---")
def E(x,A,B): return x^3+A*x^2+B*x
for aval in [5,7,-1,3/2]:
    A = 9*aval^4-68*aval^3+132*aval^2-128*aval+64
    B = -128*(aval-1)^2*aval^2*(aval^2-6*aval+6)
    S1x = 9*aval^2*(aval-2)^2; S1y2 = (18^2*3)*(aval-4)^2*(aval-2)^2*aval^6*(3*aval-4)^2
    S2x = 64*(aval-1)^2; S2y2 = (64^2*3)*(aval-4)^2*(aval-1)^2*(3*aval-4)^2
    print(f"a={aval}: S1 y^2-E(x)=", S1y2-E(S1x,A,B), " S2 y^2-E(x)=", S2y2-E(S2x,A,B))
