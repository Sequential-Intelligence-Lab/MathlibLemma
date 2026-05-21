import Mathlib

/-- The product of compact metric spaces is continuous in the Gromov-Hausdorff metric
with respect to each factor. -/
lemma GromovHausdorff.ghDist_prod_le
    {X X' Y Y' : Type*}
    [MetricSpace X] [CompactSpace X] [Nonempty X]
    [MetricSpace X'] [CompactSpace X'] [Nonempty X']
    [MetricSpace Y] [CompactSpace Y] [Nonempty Y]
    [MetricSpace Y'] [CompactSpace Y'] [Nonempty Y']
    [inst1 : MetricSpace (X × Y)]
    [inst2 : MetricSpace (X' × Y')]
    (h1 : GromovHausdorff.ghDist X X' ≤ 1)
    (h2 : GromovHausdorff.ghDist Y Y' ≤ 1) :
    GromovHausdorff.ghDist (X × Y) (X' × Y') ≤ 2 := by
  sorry
