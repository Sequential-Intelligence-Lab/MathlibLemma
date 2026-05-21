import Mathlib

/-- The number of strongly connected components of the quiver associated with a matrix equals the
number of strongly connected components of its transpose. -/
lemma Matrix.toQuiver_scc_card_eq_transpose
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n]
    (A : Matrix n n R) :
    Fintype.card (Quiver.ConnectedComponent (Matrix.toQuiver A)) =
    Fintype.card (Quiver.ConnectedComponent (Matrix.toQuiver Aᵀ)) := by
  sorry
