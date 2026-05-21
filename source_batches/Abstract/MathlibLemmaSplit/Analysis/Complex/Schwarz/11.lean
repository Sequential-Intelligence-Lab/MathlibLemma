import Mathlib

/-- If the derivative of a complex differentiable function is bounded below in norm on a ball,
and the function is injective on the ball, then it is biLipschitz on any smaller closed ball. -/
lemma biLipschitzOn_closedBall_of_deriv_bound_below
    {f : ℂ → ℂ} {c : ℂ} {R r m M : ℝ}
    (hr : 0 < r) (hrR : r ≤ R) (hm : 0 < m)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hboundAbove : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ M)
    (hboundBelow : ∀ z ∈ Metric.ball c R, m ≤ ‖deriv f z‖)
    (hinj : Set.InjOn f (Metric.ball c R)) :
    ∃ K > 0, ∀ z w ∈ Metric.closedBall c r,
      K⁻¹ * dist z w ≤ dist (f z) (f w) ∧ dist (f z) (f w) ≤ K * dist z w := by
  sorry
