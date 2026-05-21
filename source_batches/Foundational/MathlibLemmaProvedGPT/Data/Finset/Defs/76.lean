import Mathlib

lemma Finset.ssubset_empty_iff {α} {s : Finset α} :
    s ⊂ (∅ : Finset α) ↔ False := by
  constructor
  · intro h
    rcases h with ⟨hs, hnot⟩
    have hs_empty : s = (∅ : Finset α) := Finset.subset_empty.1 hs
    have : ¬ (∅ : Finset α) ⊆ (∅ : Finset α) := by
      simpa [hs_empty] using hnot
    exact this (Finset.empty_subset _)
  · intro hFalse
    exact hFalse.elim