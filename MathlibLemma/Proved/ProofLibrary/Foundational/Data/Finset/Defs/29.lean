import Mathlib

lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  classical
  constructor
  · intro h
    -- Show `s = ∅` using characterization via non-membership
    apply Finset.eq_empty_iff_forall_not_mem.mpr
    intro a
    intro ha
    have : a ∈ (∅ : Finset α) := h ha
    simpa using this
  · intro hs
    -- From `s = ∅`, any element of `s` is in `∅`
    intro a ha
    simpa [hs] using ha
