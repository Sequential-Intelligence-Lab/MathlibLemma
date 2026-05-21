import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.card_finite_mem
    (s : Seq α) (hs : s.Terminates) :
    Fintype.card {x // x ∈ s} = (Seq.toList s hs).length := by
  sorry
