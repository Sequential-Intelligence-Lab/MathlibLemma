import Mathlib

lemma convolution_comp_left_homeomorph
  {𝕜 G H E E' F : Type*} [NontriviallyNormedField 𝕜]
  [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
  [TopologicalSpace H] [AddGroup H] [IsTopologicalAddGroup H]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [MeasurableSpace H]
  [BorelSpace G] [BorelSpace H]
  (e : H ≃ₜ G)
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') :
  (MeasureTheory.convolution (fun x => f (e x)) (fun x => g (e x)) L (MeasureTheory.Measure.map e μ))
    = fun x => MeasureTheory.convolution f g L μ (e x) :=
by
  sorry
