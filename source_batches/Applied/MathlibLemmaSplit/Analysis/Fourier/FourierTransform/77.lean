import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 78: Boundedness of fourierIntegral as operator L1 → L∞
lemma VectorFourier.fourierIntegral_bounded_operator_L1_to_Linf
  {𝕜 V W : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [NormedSpace 𝕜 V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup W] [NormedSpace 𝕜 W] [TopologicalSpace W]
  (L : V →L[𝕜] W →L[𝕜] 𝕜)
  (e : AddChar 𝕜 Circle) (he : Continuous e) :
  ∃ C, 0 ≤ C ∧
    ∀ f : V → 𝕜, Integrable f →
      ‖VectorFourier.fourierIntegral e volume L.toLinearMap₁₂ f‖ ≤ C * ∫ v, ‖f v‖ := by
  sorry
