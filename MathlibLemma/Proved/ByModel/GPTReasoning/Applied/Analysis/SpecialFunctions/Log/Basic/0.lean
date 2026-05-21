import Mathlib

lemma Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  -- `n.succ` is definitionally `n + 1`, so their logs are equal
  have h : Real.log (n + 1) = Real.log (n.succ) := by
    -- rewrite `n.succ` as `n + 1` under the coercion to ℝ
    simpa [Nat.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
  exact le_of_eq h