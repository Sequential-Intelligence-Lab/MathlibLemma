import Mathlib

lemma Fin.one_add_succ {n : ℕ} (i : Fin n) :
    (1 : ℕ) + i.succ = ((1 : ℕ) + i).succ := by
  -- Use the standard lemma on `Nat`:
  --   Nat.add_succ 1 (↑i) : 1 + Nat.succ (↑i) = Nat.succ (1 + ↑i)
  have h : 1 + Nat.succ (↑i : ℕ) = Nat.succ (1 + (↑i : ℕ)) :=
    Nat.add_succ 1 (↑i)
  -- Rewrite `succ` on `Fin` and on `Nat` to get the desired form.
  -- `i.succ` coerces to `↑i + 1`, and `Nat.succ x` rewrites to `x + 1`.
  simpa [Fin.succ, Nat.succ_eq_add_one, Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h