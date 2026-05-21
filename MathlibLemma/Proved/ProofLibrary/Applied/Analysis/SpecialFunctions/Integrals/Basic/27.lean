import Mathlib

lemma integral_sin_add (a b c : ℝ) :
    ∫ x in a..b, Real.sin (x + c) = Real.cos (a + c) - Real.cos (b + c) := by
  -- Change of variables: u = x + c
  have h₁ :
      ∫ x in a..b, Real.sin (x + c)
        = ∫ x in a + c..b + c, Real.sin x := by
    simpa using
      intervalIntegral.comp_add_right (f := Real.sin) (a := a) (b := b) (c := c)
  -- Use the standard formula for the integral of sin
  have h₂ :
      ∫ x in a + c..b + c, Real.sin x
        = Real.cos (a + c) - Real.cos (b + c) := by
    simpa using Real.integral_sin (a + c) (b + c)
  -- Chain the equalities
  simpa [h₁] using h₂
