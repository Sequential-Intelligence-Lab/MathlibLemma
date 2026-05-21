import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.card_erase_lt_card
    {s : Finset ι} {i : ι} (hi : i ∈ s) :
    (s.erase i).card < s.card := by
  sorry
