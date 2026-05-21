import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 90: VectorFourier: inversion formula in L2 (skeleton)
lemma VectorFourier.fourierIntegral_inversion_L2
  {𝕜 V : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional 𝕜 V]
  (f : V → 𝕜) (hf : Integrable f) :
  f = fun x => ∫ w, VectorFourier.fourierIntegral Real.fourierChar volume (innerSL 𝕜).toLinearMap₁₂ f w *
    Real.fourierChar (Real.inner x w) := by
  sorry
