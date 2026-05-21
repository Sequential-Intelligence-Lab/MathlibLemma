import Mathlib

/-- Continuity of diameter with respect to Gromov-Hausdorff convergence of compact spaces. -/
lemma GromovHausdorff.diam_tendsto_of_ghDist_tendsto
    {X : ℕ → Type*} {Y : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (u : ℕ → GromovHausdorff.GHSpace)
    (hX : ∀ n, u n = GromovHausdorff.toGHSpace (X n))
    (hY : GromovHausdorff.toGHSpace Y =
      Filter.lim (Filter.map (fun n => u n) Filter.atTop))
    (h_conv : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Y) Filter.atTop (𝓝 0)) :
    Filter.Tendsto (fun n => diam (Set.univ : Set (X n))) Filter.atTop
      (𝓝 (diam (Set.univ : Set Y))) := by
  sorry
