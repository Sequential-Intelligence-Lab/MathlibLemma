import Mathlib

lemma integral_sin_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.sin (x + Real.pi) = - ∫ x in a..b, Real.sin x := by
  -- Use the identity sin (x + π) = - sin x, then the integral of a negated function
  simpa [Real.sin_add_pi] using
    (IntervalIntegral.integral_neg (fun x => Real.sin x) (a := a) (b := b))
