import Mathlib

lemma Finset.card_erase_lt_card'
    {ι : Type*} [DecidableEq ι] {s : Finset ι} {i : ι} (hi : i ∈ s) :
    (s.erase i).card < s.card := by
  sorry