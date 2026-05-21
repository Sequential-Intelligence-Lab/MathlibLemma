import Mathlib

lemma Finset.exists_mem_subtype_iff {α} (s : Finset α) (p : s → Prop) :
    (∃ x : s, p x) ↔ ∃ a ∈ s, p ⟨a, by assumption⟩ := by
  sorry
