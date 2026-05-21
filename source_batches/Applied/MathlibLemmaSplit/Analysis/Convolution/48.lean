import Mathlib

lemma convolution_comp_deriv_left_real
  {𝕜 E E' F : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure 𝕜) [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.IsNegInvariant μ]
  (f : 𝕜 → E) (g : 𝕜 → E')
  (hf : ContDiff 𝕜 1 f) (hg : MeasureTheory.LocallyIntegrable g μ)
  (hf_cpt : HasCompactSupport f) :
  deriv (fun x => MeasureTheory.convolution f g L μ x)
    = fun x => MeasureTheory.convolution (deriv f) g L μ x :=
by
  sorry
