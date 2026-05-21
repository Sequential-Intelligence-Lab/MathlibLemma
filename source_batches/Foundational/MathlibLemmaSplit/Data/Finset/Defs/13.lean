import Mathlib

lemma Finset.ssubset_iff_exists_insert {α} [DecidableEq α] {s t : Finset α} :
    s ⊂ t ↔ ∃ a ∈ t, s ∪ {a} = t := by
  sorry
