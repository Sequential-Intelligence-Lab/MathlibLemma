import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 22: Fourier integral commutes with convolution (skeleton of convolution theorem)
lemma Real.fourierIntegral_convolution
  (f g : ℝ → ℂ) (hf : Integrable f) (hg : Integrable g) :
  Real.fourierIntegral (fun x => ∫ t, f t * g (x - t)) =
    fun w => (Real.fourierIntegral f w) * (Real.fourierIntegral g w) := by
  sorry
