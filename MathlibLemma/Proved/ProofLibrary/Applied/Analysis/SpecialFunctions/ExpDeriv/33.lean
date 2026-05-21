import Mathlib

theorem Complex.deriv_const_mul_exp (c : ℂ) :
    deriv (fun z => c * Complex.exp z) = fun z => c * Complex.exp z := by
  -- Use the general lemma for the derivative of a constant times a function,
  -- then simplify using the known derivative of `Complex.exp`.
  simpa [Complex.deriv_exp] using
    (deriv_const_mul c Complex.exp)
