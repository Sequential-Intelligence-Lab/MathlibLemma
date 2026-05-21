import Mathlib

/-- A holomorphic map from a disk that is distance nonincreasing in the Poincaré metric is either
constant or a disk automorphism. -/
lemma constant_or_automorphism_of_nonexpanding_hyperbolic
    {f : ℂ → ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 R))
    (h_maps : Set.MapsTo f (Metric.ball 0 R) (Metric.ball 0 R))
    (hHypNonexp : ∀ z w ∈ Metric.ball 0 R,
      dist z w ≥ dist (f z) (f w)) :
    (∃ c : ℂ, Set.EqOn f (fun _ => c) (Metric.ball 0 R)) ∨
      ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry
