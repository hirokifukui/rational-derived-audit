for aval in [3, 5, 2/3]:
    a = QQ(aval)
    P2.<U,X,Y> = ProjectiveSpace(QQ,2)
    residual = (-a*(3-a)^2*U^3-32*(1+a)^3*X^3+3*(1+5*a)*(4+a+a^2)*U^2*Y+24*(1+a)^3*U*X*Y
            -3*(28+93*a+78*a^2+29*a^3)*U*Y^2-72*(1+a)^3*X*Y^2+(152+465*a+450*a^2+153*a^3)*Y^3)
    # point (1,1,1)?
    print(f"a={aval}: residual(1,1,1)=", residual(1,1,1))
    try:
        E1 = EllipticCurve_from_cubic(residual, [1,1,1], morphism=False)
        j1 = E1.j_invariant()
    except Exception as e:
        j1 = "err:"+repr(e)[:80]
    # claimed cubic model Y^2 = X(X^2+6(1-6a+a^2)X+3(3-a)(1-3a)(1-14a+a^2))
    Rx.<xx> = QQ[]
    cub = xx*(xx^2+6*(1-6*a+a^2)*xx+3*(3-a)*(1-3*a)*(1-14*a+a^2))
    E2 = EllipticCurve([0, cub[2], 0, cub[1], cub[0]])
    print(f"   j(from residual)={j1}   j(claimed model)={E2.j_invariant()}   equal:", j1==E2.j_invariant())
