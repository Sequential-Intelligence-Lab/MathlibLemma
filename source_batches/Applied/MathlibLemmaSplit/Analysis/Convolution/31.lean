import Mathlib

lemma convolution_continuous_param_left
  {𝕜 G P E E' F : Type*} [RCLike 𝕜]
  [TopologicalSpace P] [NormedSpace 𝕜 P]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : P → G → E) (g : G → E')
  (hf : Continuous (fun p => f p)) (hg : Continuous g)
  (hf_loc : ∀ p, MeasureTheory.LocallyIntegrable (f p) μ)
  (hg_cpt : HasCompactSupport g) :
  Continuous fun (p : P) x => MeasureTheory.convolution (f p) g L μ x :=
by
  sorry
