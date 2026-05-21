import Mathlib

/-- If a function is complex differentiable on a ball and its derivative is Hölder continuous of
exponent `α ∈ (0,1]`, then the function is `C^{1,α}` on any smaller ball. -/
lemma holderOnWith_deriv_to_holderOnWith_function
    {f : ℂ → ℂ} {c : ℂ} {R r α C : ℝ}
    (hr : 0 < r) (hrR : r ≤ R)
    (hα : 0 < α ∧ α ≤ 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hHolder : ∀ z w ∈ Metric.ball c R,
      ‖deriv f z - deriv f w‖ ≤ C * ‖z - w‖ ^ (α : ℝ)) :
    ∀ z w ∈ Metric.closedBall c r,
      ‖f z - f w - deriv f c * (z - w)‖ ≤
        (C * r ^ (α + 1)) * ‖z - w‖ := by
  sorry
