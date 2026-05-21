import Mathlib

lemma Fin.succ_le_iff {n : ℕ} {i j : Fin n} :
    i.succ ≤ j.succ ↔ i ≤ j := by
  -- Unfold the order on `Fin` to inequalities on the underlying `Nat` values.
  change i.1.succ ≤ j.1.succ ↔ i.1 ≤ j.1
  -- Now apply the standard lemma on natural numbers.
  simpa using (Nat.succ_le_succ_iff : i.1.succ ≤ j.1.succ ↔ i.1 ≤ j.1)
