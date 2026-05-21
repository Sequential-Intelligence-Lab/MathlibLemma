import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.enum_injective (s : Seq α) :
    Function.Injective (fun n => s.get? n) := by
  sorry
