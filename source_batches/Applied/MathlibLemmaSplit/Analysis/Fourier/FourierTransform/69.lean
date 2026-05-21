import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 70: Fourier transform of convolution in higher dimensions (skeleton)
lemma Real.fourierIntegral_convolution_nd
  {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional ℝ V]
  (f g : V → ℂ) (hf : Integrable f) (hg : Integrable g) :
  Real.fourierIntegral (fun x => ∫ v, f v * g (x - v)) =
    fun w => Real.fourierIntegral f w * Real.fourierIntegral g w := by
  sorry
