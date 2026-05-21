import Mathlib

lemma convolution_const_right
  {𝕜 G E F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G]
  (L : E →L[𝕜] 𝕜 →L[𝕜] F)
  (μ : MeasureTheory.Measure G) (f : G → E) (c : 𝕜) :
  MeasureTheory.convolution f (fun _ => c) L μ
    = fun x => (∫ t, L (f t) c ∂μ) :=
by
  sorry
