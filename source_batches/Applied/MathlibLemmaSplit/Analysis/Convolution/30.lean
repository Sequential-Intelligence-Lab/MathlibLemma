import Mathlib

lemma convolution_congr_param
  {𝕜 G P E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  [MeasurableSpace G] [AddGroup G] [TopologicalSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ] [MeasurableAdd₂ G] [MeasurableNeg G]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  {f f' : P → G → E} {g g' : P → G → E'}
  (h1 : ∀ᵐ x ∂μ, ∀ p, f p x = f' p x)
  (h2 : ∀ᵐ x ∂μ, ∀ p, g p x = g' p x) :
  (fun p x => MeasureTheory.convolution (f p) (g p) L μ x)
    = fun p x => MeasureTheory.convolution (f' p) (g' p) L μ x :=
by
  sorry
