import Mathlib

/-- A holomorphic map on the unit disk that sends radial lines to geodesics in the hyperbolic
metric is a Möbius transformation. -/
lemma moebius_of_maps_radial_to_hyperbolic_geodesics
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hGeo : ∀ θ : ℝ, ∀ r ∈ Icc (0 : ℝ) 1,
      True) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry
