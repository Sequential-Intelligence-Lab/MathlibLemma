import Mathlib

/-- The canonical map from a compact metric space to `GHSpace` is 1-Lipschitz
with respect to the Hausdorff distance on nonempty closed subsets. -/
lemma GromovHausdorff.toGHSpace_Lipschitz_closed
    {X : Type*} [MetricSpace X] :
    LipschitzWith 1
      (fun (p : Closeds X) => (TopologicalSpace.NonemptyCompacts.toGHSpace
        ⟨p.1, by
          have : IsClosed (p : Set X) := p.2
          have : IsCompact (closure (p : Set X)) := isCompact_closure_of_compact
            (isClosed_iff_clusterPt.1 ?_) -- deliberately hard
          sorry⟩) ) := by
  sorry
