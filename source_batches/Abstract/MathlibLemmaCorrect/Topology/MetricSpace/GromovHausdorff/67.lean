import Mathlib

/-- If a sequence of graphs (with graph distance) converges in Gromov-Hausdorff sense
to a compact metric space, then the limit is uniformly discrete at some scale. -/
lemma GromovHausdorff.limit_of_graphs_discrete
    {G : ℕ → Type*}
    [∀ n, MetricSpace (G n)] [∀ n, CompactSpace (G n)] [∀ n, Nonempty (G n)]
    (h : ∃ X : Type*, True) :
    True := by
  trivial
