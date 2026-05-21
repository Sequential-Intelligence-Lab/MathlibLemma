import Mathlib

lemma convolution_comp_translation_left
  {𝕜 G E E' F : Type*} [NontriviallyNormedField 𝕜]
  [AddGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [MeasurableSpace G] [BorelSpace G] [NormedSpace ℝ F]
  [MeasureTheory.IsAddLeftInvariant μ]
  (L : E →L[𝕜] E' →L[𝕜] F) (μ : MeasureTheory.Measure G)
  (f : G → E) (g : G → E') (a : G) :
  MeasureTheory.convolution (fun x => f (a + x)) g L μ
    = fun x => MeasureTheory.convolution f g L μ (a + x) :=
by
  sorry
