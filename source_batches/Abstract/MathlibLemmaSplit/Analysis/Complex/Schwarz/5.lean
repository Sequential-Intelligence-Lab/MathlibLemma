import Mathlib

/-- If a complex differentiable map on a ball is distance nonincreasing and has maximal derivative
norm at the center, then the map is affine on that ball. -/
lemma eqOn_affine_of_nonexpanding_and_deriv_max
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hLip : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ ‖deriv f c‖)
    (hNonexp : ∀ z w ∈ Metric.ball c R, dist (f z) (f w) ≤ dist z w) :
    ∃ C : ℂ, Set.EqOn f (fun z => f c + (z - c) * C) (Metric.ball c R) := by
  sorry
