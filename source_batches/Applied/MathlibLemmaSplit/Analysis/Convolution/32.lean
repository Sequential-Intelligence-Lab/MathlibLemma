import Mathlib

lemma convolution_continuous_param_right
  {𝕜 G P E E' F : Type*} [RCLike 𝕜]
  [TopologicalSpace P] [NormedSpace 𝕜 P]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.SFinite μ] [MeasureTheory.IsAddRightInvariant μ]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure G)
  (f : G → E) (g : P → G → E')
  (hf : Continuous f) (hg : Continuous (fun p => g p))
  (hf_loc : MeasureTheory.LocallyIntegrable f μ)
  (hg_cpt : ∀ p, HasCompactSupport (g p)) :
  Continuous fun (p : P) x => MeasureTheory.convolution f (g p) L μ x :=
by
  sorry
