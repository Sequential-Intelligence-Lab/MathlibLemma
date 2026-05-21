import Mathlib

theorem Complex.iteratedDeriv_exp (n : ℕ) :
    iteratedDeriv n Complex.exp = Complex.exp := by
  -- Prove by induction on n
  induction' n with n ih
  · -- Base case: n = 0
    -- iteratedDeriv 0 f = f
    simpa using (iteratedDeriv_zero (f := Complex.exp))
  · -- Inductive step: assume iteratedDeriv n exp = exp, prove for n+1
    -- First, get the global formula for the derivative of Complex.exp
    have hderiv : deriv Complex.exp = Complex.exp := by
      funext z
      -- At each point z, the derivative of exp is exp z
      simpa using (Complex.hasDerivAt_exp z).deriv
    -- Now use the recursive definition of iteratedDeriv at succ
    -- iteratedDeriv (n+1) f = deriv (iteratedDeriv n f)
    simpa [iteratedDeriv_succ, ih, hderiv]