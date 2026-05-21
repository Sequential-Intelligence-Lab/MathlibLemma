import Mathlib

theorem Complex.iteratedDeriv_exp (n : ℕ) :
    iteratedDeriv n Complex.exp = Complex.exp := by
  induction' n with n ih
  · -- Base case: n = 0
    simpa using (iteratedDeriv_zero (f := Complex.exp))
  · -- Inductive step: assume the statement for n, prove for n.succ
    -- First, identify the derivative of Complex.exp as a function
    have hderiv : deriv Complex.exp = Complex.exp := by
      funext z
      simpa using (Complex.hasDerivAt_exp z).deriv
    -- Then use the recursive formula for iteratedDeriv and the IH
    simpa [iteratedDeriv_succ, ih, hderiv]
