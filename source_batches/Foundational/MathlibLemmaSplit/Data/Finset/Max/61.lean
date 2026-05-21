import Mathlib

theorem Finset.min'_coe_nat {s : Finset ℕ} (hs : s.Nonempty) :
    (s.min' hs : WithTop ℕ) = s.min := by
  sorry
