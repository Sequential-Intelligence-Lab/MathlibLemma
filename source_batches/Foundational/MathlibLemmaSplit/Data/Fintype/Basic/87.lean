import Mathlib

lemma Finset.eq_univ_iff_forall {α : Type*} [Fintype α] (s : Finset α) :
    s = Finset.univ ↔ ∀ x, x ∈ s := by
  classical
  constructor
  · intro h x; simpa [h] using (Finset.mem_univ x)
  · intro h; ext x; constructor <;> intro hx
    · trivial
    · exact h x
