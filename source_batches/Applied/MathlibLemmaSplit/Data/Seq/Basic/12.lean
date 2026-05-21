import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.Terminates.exists_max_length
    {s : Seq α} (hs : s.Terminates) :
    ∃ n, s.TerminatedAt n ∧ ∀ m, s.TerminatedAt m → m ≤ n := by
  sorry

/-
Lemmas about nil, cons, basic structure
-/
