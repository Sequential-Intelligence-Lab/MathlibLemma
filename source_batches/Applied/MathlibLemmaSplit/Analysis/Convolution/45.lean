import Mathlib

lemma convolution_eq_zero_of_disjoint_supports
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [MeasurableSpace G] [BorelSpace G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (μ : MeasureTheory.Measure G)
  (L : E →L[𝕜] E' →L[𝕜] F)
  (f : G → E) (g : G → E')
  (hdisj : Disjoint (support f) (support g)) :
  MeasureTheory.convolution f g L μ = 0 :=
by
  sorry
