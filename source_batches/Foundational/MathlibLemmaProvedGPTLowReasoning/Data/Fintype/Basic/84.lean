import Mathlib

lemma Finset.univ_sum_univ
    {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β] :
    (Finset.univ : Finset (α ⊕ β)) =
      ((Finset.univ.image Sum.inl) ∪ (Finset.univ.image Sum.inr)) := by
  classical
  ext x <;> cases x <;> simp [Finset.mem_union, Finset.mem_image]