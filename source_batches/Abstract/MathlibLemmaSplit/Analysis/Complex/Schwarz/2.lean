import Mathlib

/-- If the norm of `dslope` of a function from `ℂ` to a strictly convex space is constant
and equal to the Lipschitz constant on a ball, then the function restricts to a geodesic
segment on that ball. -/
lemma image_ball_subset_segment_of_norm_dslope_const
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hconst : ∀ᵠ z in 𝕜 := by classical exact Filter.principal (Metric.ball c R),
      ‖dslope f c z‖ = ‖dslope f c c‖)
    (hLip : ∀ z ∈ Metric.ball c R, ‖dslope f c z‖ ≤ ‖dslope f c c‖) :
    f '' Metric.ball c R ⊆
      {x | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = f c + t • (dslope f c c)} := by
  classical
  sorry
