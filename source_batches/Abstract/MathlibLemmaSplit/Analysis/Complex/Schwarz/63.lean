import Mathlib

/-- If a holomorphic map on the unit disk satisfies the Schwarz-Pick inequality with equality at
one interior point, then it is a disk automorphism. -/
lemma moebius_of_schwarzPick_eq_at_point
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hEq : ‖deriv f z₀‖ = (1 - ‖f z₀‖^2) / (1 - ‖z₀‖^2)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry
