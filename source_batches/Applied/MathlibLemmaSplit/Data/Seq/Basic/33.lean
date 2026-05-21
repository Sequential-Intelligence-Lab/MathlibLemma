import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.TerminatedAt_append_left
    {s t : Seq α} {n : ℕ}
    (hs : s.TerminatedAt n) :
    (Seq.append s t).TerminatedAt n := by
  sorry
