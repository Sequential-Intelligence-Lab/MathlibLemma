import Mathlib

lemma Finset.empty_subset_iff {α} {s : Finset α} :
    (∅ : Finset α) ⊆ s := by
  intro a ha
  -- `ha : a ∈ (∅ : Finset α)` is impossible
  have : False := by
    simpa using ha
  exact this.elim
