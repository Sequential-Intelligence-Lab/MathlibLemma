import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sum_erase_eq_add_of_not_mem
    [AddCommMonoid β] {s : Finset ι} {i : ι} (hi : i ∉ s)
    (f : ι → β) :
    ∑ j in s.erase i, f j = ∑ j in s, f j := by
  sorry
