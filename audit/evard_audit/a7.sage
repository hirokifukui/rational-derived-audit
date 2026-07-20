Rmn.<xx,mm,nn> = PolynomialRing(QQ)
K = 9*(2*mm+1)^2*(2*nn+1)^2
pp = 3*(xx-(2*mm+1)^2)*(xx-3*(2*nn+1)^2)
# Solve for real root R so that d/dx[(x^2+K)(x-R)] == pp
# p = (x^2+K)(x-R); p' = 3x^2 -2R x + K.  Match constant/linear.
# candidate readings of the paper's garbled factor:
for label, fac in [("6*(mm(mm+1)+3nn(nn+1)+1)", xx-6*(mm*(mm+1)+3*nn*(nn+1)+1)),
                   ("6*(mm(mm+1)+3nn(nn+1))+1", xx-6*(mm*(mm+1)+3*nn*(nn+1))-1)]:
    p=(xx^2+K)*fac
    print(label, "  p'==pp?", p.derivative(xx)==pp)
