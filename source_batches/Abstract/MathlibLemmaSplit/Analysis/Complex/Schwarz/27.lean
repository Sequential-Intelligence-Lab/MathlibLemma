import Mathlib

/-- A complex differentiable map defined on a punctured disk with bounded derivative extends
holomorphically to the center. -/
lemma differentiableAt_of_deriv_bounded_on_puncturedDisk
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R \ {c}))
    (hBound : ∃ M : ℝ, ∀ z ∈ Metric.ball c R \ {c}, ‖deriv f z‖ ≤ M) :
    DifferentiableAt ℂ f c := by
  sorry
