import Mathlib

lemma Finset.eq_empty_of_subset_empty {α} {s : Finset α}
    (h : s ⊆ (∅ : Finset α)) : s = ∅ := by
  -- Use the characterization of emptiness by "no elements are in the set"
  apply Finset.eq_empty_iff_forall_not_mem.mpr
  intro a ha
  -- From the subset assumption, any element of `s` is in `∅`
  have : a ∈ (∅ : Finset α) := h ha
  -- But nothing is in the empty set
  simpa using this
