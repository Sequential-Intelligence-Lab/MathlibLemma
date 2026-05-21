import Mathlib

/-- If a sequence of nonempty compacts in a metric space is Cauchy with respect to the
Hausdorff distance, then their images in `GHSpace` form a Cauchy sequence. -/
lemma GromovHausdorff.cauchySeq_toGHSpace_of_cauchySeq_hausdorff
    {X : Type*} [MetricSpace X]
    (u : ℕ → NonemptyCompacts X)
    (hu : CauchySeq u) :
    CauchySeq (fun n => (u n).toGHSpace) := by
  sorry
