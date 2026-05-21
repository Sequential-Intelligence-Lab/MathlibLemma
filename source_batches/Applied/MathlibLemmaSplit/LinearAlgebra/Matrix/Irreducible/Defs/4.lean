import Mathlib

/-- A nonempty strongly connected quiver has at least one cycle. -/
lemma Quiver.exists_cycle_of_nonempty_stronglyConnected
    {V : Type*} [Quiver V] [Fintype V]
    (h : Quiver.IsSStronglyConnected V) :
    ∃ v : V, ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry
