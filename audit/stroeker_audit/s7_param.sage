Rt.<t> = FunctionField(QQ)
T = (t^2+t+1)/(3*t)
# claim: (3T+1)(27T-23)(9T+7)^2 = square  <=> (9t-7)^2+32 = square
lhs = (3*T+1)*(27*T-23)   # the non-square part (9T+7)^2 factored out
rhs = (9*t-7)^2+32
print("(3T+1)(27T-23) as fn of t:", (lhs).factor())
print("(9t-7)^2+32 =", rhs.factor())
print("ratio lhs/rhs:", (lhs/rhs).factor())
# So condition (3T+1)(27T-23)=square iff rhs=square iff ratio is square.
r=(lhs/rhs)
print("lhs/rhs is a perfect square in Q(t)?", (r).numerator().is_square() if False else (r))

# param (1+t)/(1-t)=u-2/u
u=var('u')
# check: if (1+t)/(1-t)=u-2/u then (9t-7)^2+32 is a square
tt = solve((1+var('t'))/(1-var('t'))==u-2/u, var('t'))
print("solve t:",tt)
