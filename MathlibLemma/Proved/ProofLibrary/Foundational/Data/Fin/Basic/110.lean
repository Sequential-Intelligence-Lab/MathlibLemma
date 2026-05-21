import Mathlib

lemma Fin.succ_lt_iff {n : ℕ} {i j : Fin n} :
    i.succ < j.succ ↔ i < j := by
  -- Rewrite the inequalities on `Fin` in terms of the underlying `ℕ` values.
  change Nat.succ (i : ℕ) < Nat.succ (j : ℕ) ↔ (i : ℕ) < (j : ℕ)
  -- Now use the standard natural number lemma.
  simpa [Fin.succ, Nat.succ_lt_succ_iff]
