import Mathlib

/-- If a map from `ℂ` to a strictly convex normed space maps a ball into a smaller concentric ball
and has derivative norm equal to the radius ratio at the center, then the image of any radius is a
straight segment. -/
lemma image_segment_eq_segment_of_norm_deriv_eq_div
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R₁ R₂ : ℝ}
    (hR₁ : 0 < R₁) (hR₂ : 0 < R₂)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R₁))
    (h_maps : Set.MapsTo f (Metric.ball c R₁) (Metric.ball (f c) R₂))
    (hderiv : ‖deriv f c‖ = R₂ / R₁) :
    ∀ θ : ℝ, f '' {z | ∃ t ∈ (Icc (0 : ℝ) R₁), z = c + t * Complex.exp (θ * Complex.I)} ⊆
      {x | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = f c + t • (deriv f c)} := by
  sorry
