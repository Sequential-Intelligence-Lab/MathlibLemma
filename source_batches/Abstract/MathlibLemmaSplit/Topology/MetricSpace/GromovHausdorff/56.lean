import Mathlib

/-- A sequence of compact metric spaces with diameters converging to zero has
Gromov-Hausdorff limit a singleton. -/
lemma GromovHausdorff.limit_singleton_of_diam_tendsto_zero
    {X : ℕ → Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    (h : Filter.Tendsto (fun n => diam (Set.univ : Set (X n))) Filter.atTop (𝓝 0)) :
    ∃ (Y : Type*) [MetricSpace Y] [CompactSpace Y] [Subsingleton Y],
      Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y) Filter.atTop (𝓝 0) := by
  sorry
