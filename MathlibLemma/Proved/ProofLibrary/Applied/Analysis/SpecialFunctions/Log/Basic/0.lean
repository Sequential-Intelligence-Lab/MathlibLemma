import Mathlib

lemma Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  -- First, show (n + 1 : ℕ) = n.succ
  have h_nat : (n + 1 : ℕ) = n.succ := by
    simp [Nat.succ_eq_add_one]
  -- Coerce this equality to ℝ
  have h_real : ((n + 1 : ℕ) : ℝ) = (n.succ : ℝ) := by
    simpa using congrArg (fun k : ℕ => (k : ℝ)) h_nat
  -- Apply Real.log to both sides
  have h_log : Real.log (n + 1) = Real.log (n.succ) := by
    -- The coercions match exactly with the original statement, so:
    simpa using congrArg Real.log h_real
  -- Inequality from equality
  exact le_of_eq h_log
