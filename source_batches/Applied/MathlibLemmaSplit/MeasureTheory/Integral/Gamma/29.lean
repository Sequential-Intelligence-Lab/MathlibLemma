import Mathlib

/-- The Fourier transform of `exp(-π x^2)` is itself. -/
lemma Real.fourier_exp_neg_pi_sq :
    FourierTransform.fourierIntegral (fun x : ℝ => Real.exp (-Real.pi * x ^ 2)) =
      fun ξ : ℝ => Real.exp (-Real.pi * ξ ^ 2) := by
  sorry
