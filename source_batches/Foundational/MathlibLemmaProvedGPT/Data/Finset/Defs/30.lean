import Mathlib

lemma Finset.empty_subset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊆ s := by
  intro x hx
  -- `hx : x ∈ (∅ : Finset α)` is impossible
  have : False := Finset.not_mem_empty x hx
  exact this.elim