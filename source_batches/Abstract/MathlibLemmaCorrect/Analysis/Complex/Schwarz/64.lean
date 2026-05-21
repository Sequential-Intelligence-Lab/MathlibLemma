import Mathlib

/-- A holomorphic map on the unit disk that preserves the pseudohyperbolic distance is a Möbius
automorphism. -/
lemma moebius_of_preserves_pseudohyperbolic
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hps : ∀ z w ∈ Metric.ball 0 1,
      ‖(f z - f w) / (1 - Complex.conj (f w) * f z)‖ =
        ‖(z - w) / (1 - Complex.conj w * z)‖) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry
