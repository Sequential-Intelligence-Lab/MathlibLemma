import Mathlib

lemma convolution_tsupport_subset_add_tsupport
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [BorelSpace G]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  tsupport (MeasureTheory.convolution f g L μ) ⊆
    tsupport f + tsupport g :=
by
  sorry
