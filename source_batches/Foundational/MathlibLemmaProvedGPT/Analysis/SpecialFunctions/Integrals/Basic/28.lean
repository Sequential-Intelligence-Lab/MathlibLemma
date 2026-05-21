import Mathlib

lemma integral_cos_add (a b c : ℝ) :
    ∫ x in a..b, Real.cos (x + c) = Real.sin (b + c) - Real.sin (a + c) := by
  -- First, rewrite the integral by changing variables u = x + c.
  -- Mathlib has a lemma for composition with (+ c) on the right.
  have htrans :
      ∫ x in a..b, Real.cos (x + c) =
        ∫ x in a + c..b + c, Real.cos x := by
    -- `intervalIntegral.integral_comp_add_right` says:
    -- ∫ x in a..b, f (x + c) = ∫ x in a + c..b + c, f x
    simpa using
      (intervalIntegral.integral_comp_add_right (f := Real.cos) (a := a) (b := b) (c := c))
  -- Now apply the known formula for the integral of cos on the translated interval.
  -- Real.integral_cos : ∫ x in A..B, Real.cos x = Real.sin B - Real.sin A
  have hcos :
      ∫ x in a + c..b + c, Real.cos x =
        Real.sin (b + c) - Real.sin (a + c) := by
    simpa using (Real.integral_cos (a := a + c) (b := b + c))
  -- Combine the two equalities.
  simpa [htrans] using hcos