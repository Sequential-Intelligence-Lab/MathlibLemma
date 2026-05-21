import Mathlib

/-- If two sequences of compact metric spaces converge in Gromov-Hausdorff distance and the
limits are isometric, then the Gromov-Hausdorff distance between the terms of the sequences
tends to zero. -/
lemma GromovHausdorff.ghDist_tendsto_zero_of_two_limits
    {X Y : ℕ → Type*} {Z W : Type*}
    [∀ n, MetricSpace (X n)] [∀ n, CompactSpace (X n)] [∀ n, Nonempty (X n)]
    [∀ n, MetricSpace (Y n)] [∀ n, CompactSpace (Y n)] [∀ n, Nonempty (Y n)]
    [MetricSpace Z] [CompactSpace Z] [Nonempty Z]
    [MetricSpace W] [CompactSpace W] [Nonempty W]
    (hX : Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) Z) Filter.atTop (𝓝 0))
    (hY : Filter.Tendsto (fun n => GromovHausdorff.ghDist (Y n) W) Filter.atTop (𝓝 0))
    (hZW : Nonempty (Z ≃ᵢ W)) :
    Filter.Tendsto (fun n => GromovHausdorff.ghDist (X n) (Y n)) Filter.atTop (𝓝 0) := by
  sorry
