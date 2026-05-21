import Mathlib

lemma convolution_integrable_of_integrable_pair
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [IsTopologicalAddGroup G] [NormedSpace ℝ F]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E')
  (hf : Integrable f μ) (hg : Integrable g μ) :
  Integrable (MeasureTheory.convolution f g L μ) μ :=
by
  sorry
