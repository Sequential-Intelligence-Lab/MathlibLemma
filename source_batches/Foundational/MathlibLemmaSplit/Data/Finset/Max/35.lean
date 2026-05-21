import Mathlib

theorem Finset.min'_eq_min'_erase_insert {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) (a : α) (ha : a ∈ s) :
    s.min' hs = (insert a (s.erase a)).min' (by
      have : (s.erase a).Nonempty := by
        sorry
      exact (this.mono (by intro x hx; exact Or.inr (mem_of_mem_erase hx))) ) := by
  sorry
