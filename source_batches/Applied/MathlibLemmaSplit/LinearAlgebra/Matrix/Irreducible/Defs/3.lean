import Mathlib

/-- In a finite quiver, any vertex that can reach all others is in a strongly connected component
equal to the whole vertex set. -/
lemma Quiver.exists_unique_strongComponent_of_reaches_all
    {V : Type*} [Quiver V] [Fintype V]
    (v : V)
    (h : ∀ w, Nonempty (Quiver.Path v w)) :
    ∀ w, Nonempty (Quiver.Path w v) := by
  sorry
