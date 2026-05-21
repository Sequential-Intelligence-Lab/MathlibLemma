import Mathlib

/-- If `f` is complex differentiable on a ball and has derivative bounded by `L`, then it is
`L`-Lipschitz on any smaller closed ball. -/
lemma lipschitzOnWith_of_deriv_bound_on_ball
    {f : ℂ → ℂ} {c : ℂ} {R r L : ℝ}
    (hrR : 0 < r) (hrR' : r ≤ R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hbound : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ L) :
    LipschitzOnWith L f (Metric.closedBall c r) := by
  sorry
