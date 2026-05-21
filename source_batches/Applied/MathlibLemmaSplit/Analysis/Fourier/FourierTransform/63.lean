import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 64: VectorFourier transform of a tensor product factorizes
lemma VectorFourier.fourierIntegral_tensor_product
  {𝕜 V W : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [NormedSpace 𝕜 V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup W] [NormedSpace 𝕜 W] [MeasurableSpace W] [BorelSpace W]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  (e : AddChar 𝕜 Circle)
  (μ : Measure V) (ν : Measure W)
  (L1 : V →L[𝕜] V →L[𝕜] 𝕜) (L2 : W →L[𝕜] W →L[𝕜] 𝕜)
  (f : V → E) (g : W → F) :
  VectorFourier.fourierIntegral e (μ.prod ν) (L1.prod_map L2).toLinearMap₁₂
    (fun p : V × W => (f p.1, g p.2)) =
    fun w : V × W =>
      (VectorFourier.fourierIntegral e μ L1.toLinearMap₁₂ f w.1,
       VectorFourier.fourierIntegral e ν L2.toLinearMap₁₂ g w.2) := by
  sorry
