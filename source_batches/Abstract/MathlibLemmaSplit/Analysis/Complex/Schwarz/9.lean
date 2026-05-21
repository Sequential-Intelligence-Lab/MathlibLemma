import Mathlib

/-- If a complex differentiable map sends a ball into a strictly smaller ball with the same center,
then its derivative at the center has strictly smaller norm than the ratio of radii. -/
lemma norm_deriv_lt_div_of_mapsTo_strictSubball
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R₁ R₂ : ℝ}
    (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hsub : R₂ < R₁)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R₁))
    (h_maps : Set.MapsTo f (Metric.ball c R₁) (Metric.ball (f c) R₂)) :
    ‖deriv f c‖ < R₂ / R₁ := by
  sorry
