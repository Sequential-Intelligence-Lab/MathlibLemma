import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.fold_snoc
    (s : Seq α) (init : β) (f : β → α → β) (x : α) :
    (Seq.append s (Seq.cons x Seq.nil)).fold init f
      = (s.fold init f).update 0 (fun b => f b x) := by
  sorry
