import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.append_injective_left
    (s : Seq α) :
    Function.Injective fun t : Seq α => Seq.append s t := by
  sorry
