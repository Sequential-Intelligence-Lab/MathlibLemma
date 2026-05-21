import Mathlib

/-- If two pointed compact metric spaces are `ε`-close in pointed Gromov-Hausdorff distance,
then the Gromov-Hausdorff distance between underlying spaces is bounded by `ε`. -/
lemma GromovHausdorff.of_pointed_ghDist_le
    {X Y : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    (x₀ : X) (y₀ : Y) {ε : ℝ}
    (h : infEdist x₀ y₀ ≤ ENNReal.ofReal ε) :
    GromovHausdorff.ghDist X Y ≤ ε := by
  sorry
