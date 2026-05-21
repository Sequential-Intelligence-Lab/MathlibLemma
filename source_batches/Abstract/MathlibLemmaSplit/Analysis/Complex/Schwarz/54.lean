import Mathlib

/-- A holomorphic function on a disk with bounded derivative in norm and vanishing derivative at
the center is of quadratic order at the center. -/
lemma norm_le_C_mul_dist_sq_of_deriv_zero
    {f : ℂ → ℂ} {c : ℂ} {R M : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hDerivZero : deriv f c = 0)
    (hDerivBound : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ M) :
    ∃ C : ℝ, ∀ z ∈ Metric.ball c R,
      ‖f z - f c‖ ≤ C * dist z c ^ 2 := by
  sorry
