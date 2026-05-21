import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 29: Pointwise multiplication in space corresponds to convolution in frequency
lemma Real.fourierIntegral_mul_eq_convolution_frequency
  (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) :
  Real.fourierIntegral (fun x => f x * g x)
    =
  fun w => ∫ t, Real.fourierIntegral f (w - t) * Real.fourierIntegral g t := by
  sorry
