import Mathlib

lemma integral_cos_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.cos (x + Real.pi) = - ∫ x in a..b, Real.cos x := by
  -- Pointwise identity: cos (x + π) = - cos x
  have hcos : ∀ x : ℝ, Real.cos (x + Real.pi) = - Real.cos x := by
    intro x
    simpa using Real.cos_add_pi x
  -- First, rewrite the integrand using the pointwise identity
  have h_int :
      ∫ x in a..b, Real.cos (x + Real.pi)
        = ∫ x in a..b, - Real.cos x := by
    refine intervalIntegral.integral_congr ?h
    intro x hx
    -- The equality holds for all x, so we can ignore hx
    exact hcos x
  -- Now use linearity of the interval integral to pull out the minus sign
  calc
    ∫ x in a..b, Real.cos (x + Real.pi)
        = ∫ x in a..b, - Real.cos x := h_int
    _ = - ∫ x in a..b, Real.cos x := by
          simpa using (intervalIntegral.integral_neg (fun x => Real.cos x) a b)