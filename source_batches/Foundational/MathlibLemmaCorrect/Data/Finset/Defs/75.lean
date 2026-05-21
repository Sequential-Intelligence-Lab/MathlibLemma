import Mathlib

lemma Finset.mem_of_ssubset_left {α} {s t : Finset α} {a : α}
    (h : s ⊂ t) (ha : a ∈ t) (hnot : a ∉ s → False) : a ∈ s := by
  sorry
