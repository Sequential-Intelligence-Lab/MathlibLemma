import Mathlib

lemma Finset.ssubset_empty_iff {α} {s : Finset α} :
    s ⊂ (∅ : Finset α) ↔ False := by
  constructor
  · intro h
    rcases h with ⟨hsub, hnot⟩
    -- From s ⊆ ∅, we get s = ∅
    have hempty : s = (∅ : Finset α) := Finset.subset_empty.1 hsub
    subst hempty
    -- Now we have hnot : ¬ (∅ : Finset α) ⊆ (∅ : Finset α),
    -- but ∅ ⊆ ∅ holds trivially.
    have hsubempty : (∅ : Finset α) ⊆ (∅ : Finset α) := by
      intro x hx
      simpa using hx
    exact hnot hsubempty
  · intro hFalse
    exact False.elim hFalse
