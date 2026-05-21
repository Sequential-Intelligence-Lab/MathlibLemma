import Mathlib

theorem Complex.deriv_exp_add (a : ℂ) :
    deriv (fun z => Complex.exp (z + a)) = fun z => Complex.exp (z + a) := by
  funext z
  -- Derivative of the inner function z ↦ z + a is 1
  have h_g : HasDerivAt (fun z : ℂ => z + a) 1 z := by
    simpa using (hasDerivAt_id z).add_const a
  -- Apply chain rule with exp ∘ (· + a)
  have h := (Complex.hasDerivAt_exp (z + a)).comp z h_g
  -- Extract the derivative and simplify
  simpa using h.deriv