import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.length_take_eq_min
    (s : Seq α) (n : ℕ) :
    (s.take n).length' = min s.length' n := by
  sorry
