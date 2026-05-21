import Mathlib

lemma integral_sin_shift_pi (a b : ℝ) :
    ∫ x in a..b, Real.sin (x + Real.pi) = - ∫ x in a..b, Real.sin x := by
  have h :
      (fun x : ℝ => Real.sin (x + Real.pi)) =
        (fun x : ℝ => - Real.sin x) := by
    funext x
    -- `Real.sin_add_pi` states `Real.sin (x + Real.pi) = - Real.sin x`
    simpa [Real.sin_add_pi]
  -- Rewrite the integrand using `h`, then use the integral of a negated function
  simpa [h, intervalIntegral.integral_neg]