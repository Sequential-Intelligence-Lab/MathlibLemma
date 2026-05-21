import Mathlib

lemma integral_cos_add (a b c : ℝ) :
    ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
  -- First, shift the variable by `c` using the change-of-variables lemma.
  have h₁ :
      ∫ x in a..b, Real.cos (x + c) =
        ∫ u in a + c..b + c, Real.cos u := by
    simpa using
      (intervalIntegral.integral_comp_add_right
        (f := fun x => Real.cos x) (a := a) (b := b) (c := c))
  -- Then apply the standard integral formula for cosine on the shifted interval.
  have h₂ :
      ∫ u in a + c..b + c, Real.cos u =
        Real.sin (b + c) - Real.sin (a + c) := by
    simpa using Real.integral_cos (a + c) (b + c)
  -- Combine the two equalities.
  calc
    ∫ x in a..b, Real.cos (x + c)
        = ∫ u in a + c..b + c, Real.cos u := h₁
    _   = Real.sin (b + c) - Real.sin (a + c) := h₂
