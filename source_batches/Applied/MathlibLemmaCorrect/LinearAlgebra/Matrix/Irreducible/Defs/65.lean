import Mathlib

/-- For a nonnegative irreducible matrix, the associated quiver has a unique strongly connected
component. -/
lemma Matrix.IsIrreducible.unique_stronglyConnectedComponent
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∀ v w : Quiver.ConnectedComponent (Matrix.toQuiver A), v = w := by
  sorry
