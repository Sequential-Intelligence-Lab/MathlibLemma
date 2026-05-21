import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 63: Plancherel identity for VectorFourier (skeleton)
lemma VectorFourier.plancherel_identity
  {𝕜 V : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional 𝕜 V]
  (f g : V → 𝕜) (hf : Integrable f) (hg : Integrable g) :
  ∫ v, (f v) * IsROrC.conj (g v) =
    ∫ w, (VectorFourier.fourierIntegral Real.fourierChar volume (innerSL 𝕜).toLinearMap₁₂ f w) *
      IsROrC.conj (VectorFourier.fourierIntegral Real.fourierChar volume (innerSL 𝕜).toLinearMap₁₂ g w) := by
  sorry
