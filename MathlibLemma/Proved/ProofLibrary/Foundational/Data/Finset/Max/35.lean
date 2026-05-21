import Mathlib

theorem Finset.min'_eq_min'_erase_insert {α} [LinearOrder α] [DecidableEq α]
    {s : Finset α} (hs : s.Nonempty) (a : α) (ha : a ∈ s) :
    s.min' hs = (insert a (s.erase a)).min' (by
      -- Provide a Nonempty witness for `insert a (s.erase a)`
      refine ⟨a, ?_⟩
      simp
    ) := by
  classical
  -- Use the standard identity `insert_erase ha : insert a (s.erase a) = s`
  -- to rewrite the right-hand side.
  simpa [Finset.insert_erase ha]
