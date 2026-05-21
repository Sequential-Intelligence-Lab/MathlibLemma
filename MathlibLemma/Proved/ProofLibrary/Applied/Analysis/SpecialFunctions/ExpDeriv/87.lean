import Mathlib

theorem Real.deriv_const_mul_exp (c : ℝ) :
    deriv (fun t => c * Real.exp t) = fun t => c * Real.exp t := by
  classical
  -- First, use the general rule for the derivative of a constant multiple
  have h :
      deriv (fun t => c * Real.exp t) = fun t => c * deriv Real.exp t := by
    simpa using (deriv_const_mul (c := c) (f := Real.exp))
  -- Then rewrite using the known derivative of exp
  simpa [Real.deriv_exp] using h
