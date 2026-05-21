import Mathlib

/--
This lemma is false as stated. If `V` is empty, the hypothesis holds vacuously,
but the conclusion (existence of a vertex `v`) fails. It requires an additional
`[Nonempty V]` assumption.
-/
lemma Quiver.exists_cycle_of_outDegree_pos
    {V : Type*} [Quiver V] [Fintype V]
    (h : ∀ v : V, ¬ IsEmpty (Σ w, v ⟶ w)) :
    ∃ v : V, ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry
