import Mathlib

theorem Complex.deriv_exp_add (a : ℂ) :
    deriv (fun z => Complex.exp (z + a)) = fun z => Complex.exp (z + a) := by
  funext z
  -- derivative of z ↦ z + a is 1
  have h_add : HasDerivAt (fun z : ℂ => z + a) (1 : ℂ) z := by
    have h_id : HasDerivAt (fun z : ℂ => z) (1 : ℂ) z := hasDerivAt_id (x := z)
    simpa using h_id.add_const a
  -- chain rule for exp ∘ (· + a)
  have h_comp :
      HasDerivAt (fun z => Complex.exp (z + a))
        (Complex.exp (z + a) * 1) z := by
    -- start from derivative of exp and compose with z ↦ z + a
    simpa [Function.comp] using
      (Complex.hasDerivAt_exp (z + a)).comp z h_add
  -- extract statement about `deriv` and simplify
  have h_deriv :
      deriv (fun z => Complex.exp (z + a)) z =
        Complex.exp (z + a) * 1 := h_comp.deriv
  simpa [one_mul] using h_deriv