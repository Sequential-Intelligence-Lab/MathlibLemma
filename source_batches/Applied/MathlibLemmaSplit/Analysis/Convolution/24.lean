import Mathlib

lemma convolution_Lp_exists_of_Lp_pair
  {p q : ℝ≥0∞} {𝕜 G E E' F : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (hpq : 1 / p.toReal + 1 / q.toReal = 1)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : MeasureTheory.Lp E p μ) (g : MeasureTheory.Lp E' q μ) :
  ∀ᵐ x ∂μ, MeasureTheory.ConvolutionExistsAt (fun y => f y) (fun y => g y) x L μ :=
by
  sorry
