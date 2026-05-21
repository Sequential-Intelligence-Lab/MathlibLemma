import Mathlib

/-- The distance in `GHSpace` between the images of two nonempty compacts
of the same ambient space is at most the Hausdorff distance between them. -/
lemma GromovHausdorff.dist_toGHSpace_le_hausdorffDist
    {X : Type*} [MetricSpace X]
    (p q : NonemptyCompacts X) :
    dist (p.toGHSpace) (q.toGHSpace) ≤ hausdorffDist (p : Set X) (q : Set X) := by
  sorry
