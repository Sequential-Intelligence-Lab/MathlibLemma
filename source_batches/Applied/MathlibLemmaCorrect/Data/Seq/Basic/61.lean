import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.fold_constant
    (s : Seq α) (init : β) (c : β) :
    (s.fold init (fun _ _ => c)) = Seq.cons init (Seq.const c) := by
  sorry
