import Mathlib

/-- For an irreducible nonnegative matrix, the digraph is strongly connected. -/
lemma Matrix.IsIrreducible.toQuiver_stronglyConnected
    {n R : Type*} [Ring R] [LinearOrder R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    Quiver.IsSStronglyConnected (Matrix.toQuiver A) := by
  sorry
