import Mathlib

/-- The map from nonempty compacts of a metric space to `GHSpace` is injective up to isometry. -/
lemma GromovHausdorff.NonemptyCompacts.toGHSpace_injective_quot
    {X : Type*} [MetricSpace X]
    (p q : NonemptyCompacts X)
    (h : p.toGHSpace = q.toGHSpace) :
    Nonempty ((p : Set X) ≃ᵢ (q : Set X)) := by
  sorry
