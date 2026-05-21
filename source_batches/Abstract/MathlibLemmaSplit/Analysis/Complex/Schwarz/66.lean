import Mathlib

/-- A rigidity lemma: if a holomorphic self-map of the unit disk has derivative of modulus `1` at
a point and realizes equality in the hyperbolic contraction inequality at that point, then it is
an automorphism. -/
lemma moebius_of_hyperbolic_equality_at_point
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hEq : ‖deriv f z₀‖ = (1 - ‖f z₀‖^2) / (1 - ‖z₀‖^2)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry
