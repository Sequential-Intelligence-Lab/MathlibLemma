import Mathlib

theorem Complex.deriv_exp_sub (a : ℂ) :
    deriv (fun z => Complex.exp (z - a)) = fun z => Complex.exp (z - a) := by
  funext z
  -- Derivative of the inner function g(z) = z - a is 1
  have h_inner : HasDerivAt (fun w : ℂ => w - a) (1 : ℂ) z := by
    simpa [sub_eq_add_neg] using
      (hasDerivAt_id (x := z)).sub_const a
  -- Apply the chain rule to f ∘ g, where f = exp, g = (· - a)
  have h :
      HasDerivAt (fun w : ℂ => Complex.exp (w - a))
        (Complex.exp (z - a)) z := by
    simpa [Function.comp, sub_eq_add_neg, mul_one] using
      (Complex.hasDerivAt_exp (x := z - a)).comp z h_inner
  -- Extract the value of the derivative from the HasDerivAt proof
  simpa using h.deriv