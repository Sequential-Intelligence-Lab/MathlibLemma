import Mathlib

/-- In a strongly connected quiver, every vertex has a nontrivial incoming path. -/
lemma Quiver.IsSStronglyConnected.exists_nontrivial_path_to
    {V : Type*} [Quiver V] (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ w : V, ∃ p : Quiver.Path w v, 0 < p.length := by
  sorry
