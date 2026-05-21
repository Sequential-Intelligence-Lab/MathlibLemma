import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.Terminates_of_terminates_take
    {s : Seq α} {n : ℕ}
    (h : (s.take n).Terminates)
    (hfull : ∀ m, m < n → ∃ x, s.get? m = some x) :
    s.Terminates := by
  sorry
