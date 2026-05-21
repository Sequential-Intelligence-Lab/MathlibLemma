import Mathlib

lemma fresh_Finset_sum_erase_eq_add_of_not_mem''
    {ι β : Type*} [DecidableEq ι] [AddCommMonoid β]
    (s : Finset ι) (i : ι) (hi : i ∉ s) (f : ι → β) :
    ∑ j ∈ s.erase i, f j = ∑ j ∈ s, f j := by
  sorry