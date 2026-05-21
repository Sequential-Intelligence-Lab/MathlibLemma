import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.sum_eq_sum_filter_ne
    [AddCommMonoid β] {s : Finset ι} (i : ι) (f : ι → β) :
    ∑ j in s, f j =
      f i * if i ∈ s then (1 : β) else 0 +
      ∑ j in s.filter (fun j => j ≠ i), f j := by
  sorry
