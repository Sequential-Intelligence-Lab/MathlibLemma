import Mathlib

/-- If a holomorphic map from the unit disk to itself has a sequence of distinct fixed points
converging inside the disk, then it is the identity. -/
lemma eqOn_id_of_fixed_points_converge_inside
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (z : ℕ → ℂ)
    (hz_in : ∀ n, z n ∈ Metric.ball 0 1)
    (hz_fix : ∀ n, f (z n) = z n)
    (hz_distinct : ∀ m n, m ≠ n → z m ≠ z n)
    (hz_tendsto : Tendsto z atTop (𝓝 (0 : ℂ))) :
    Set.EqOn f id (Metric.ball 0 1) := by
  sorry
