import Mathlib

lemma convolution_comm_of_L_symmetric
  {𝕜 G E E' F : Type*} [RCLike 𝕜]
  [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.IsNegInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (L_symm : ∀ x y, L x y = (L.flip y) x)
  (f : G → E) (g : G → E') :
  MeasureTheory.convolution f g L μ = MeasureTheory.convolution g f L μ :=
by
  sorry
