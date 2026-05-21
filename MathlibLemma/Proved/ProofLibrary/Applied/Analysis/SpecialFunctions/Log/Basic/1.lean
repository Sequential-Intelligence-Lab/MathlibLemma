import Mathlib

lemma Real.log_natCast_succ (n : ℕ) :
    Real.log (Nat.succ n) = Real.log (n + 1) := by
  simpa [Nat.succ_eq_add_one]
