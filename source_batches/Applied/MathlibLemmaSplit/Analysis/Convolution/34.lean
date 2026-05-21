import Mathlib

lemma convolution_real_hasDerivAt_twice_right
  {𝕜 E E' F : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [NormedAddCommGroup E'] [NormedAddCommGroup F]
  [NormedSpace 𝕜 E] [NormedSpace 𝕜 E'] [NormedSpace 𝕜 F]
  [NormedSpace ℝ E] [NormedSpace ℝ E'] [NormedSpace ℝ F]
  (L : E →L[𝕜] E' →L[𝕜] F)
  (μ : MeasureTheory.Measure 𝕜) [MeasureTheory.IsAddLeftInvariant μ]
  (f : 𝕜 → E) (g : 𝕜 → E')
  (hf : MeasureTheory.LocallyIntegrable f μ)
  (hg : ContDiff 𝕜 2 g) (hg_cpt : HasCompactSupport g) (x₀ : 𝕜) :
  HasDerivAt (fun x => MeasureTheory.convolution f g L μ x)
    (MeasureTheory.convolution f (MeasureTheory.deriv (fun x => MeasureTheory.deriv g x)) L μ x₀) x₀ :=
by
  sorry
