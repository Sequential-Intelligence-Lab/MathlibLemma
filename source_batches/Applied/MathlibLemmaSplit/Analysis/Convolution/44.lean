import Mathlib

lemma convolution_compLinear_isometry
  {𝕜 G E E' F F₂ : Type*} [RCLike 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F] [NormedAddCommGroup F₂]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace 𝕜 F₂]
  [NormedSpace ℝ F] [NormedSpace ℝ F₂]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (T : F →L[𝕜] F₂) (hT : Isometry T)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  T ∘ MeasureTheory.convolution f g L μ
    = MeasureTheory.convolution f g (T.compL L) μ :=
by
  sorry
