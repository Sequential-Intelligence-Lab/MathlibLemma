import Mathlib

/-- In a strongly connected quiver, every vertex has a nontrivial outgoing path. -/
lemma Quiver.IsSStronglyConnected.exists_nontrivial_path_from
    {V : Type*} [Quiver V] (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ w : V, ∃ p : Quiver.Path v w, 0 < p.length := by
  sorry
