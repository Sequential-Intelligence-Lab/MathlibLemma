import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.drop_add
    (s : Seq α) (m n : ℕ) :
    s.drop (m + n) = (s.drop m).drop n := by
  -- extensionality for sequences: equal if all positions are equal
  ext i
  -- reduce `drop` under `get?` and normalize arithmetic
  simp [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc]