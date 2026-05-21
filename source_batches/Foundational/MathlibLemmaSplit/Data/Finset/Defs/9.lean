import Mathlib

lemma Finset.ssubset_iff_card_lt {α} [DecidableEq α] {s t : Finset α} (h : s ⊆ t) :
    s ⊂ t ↔ s.card < t.card := by
  sorry
