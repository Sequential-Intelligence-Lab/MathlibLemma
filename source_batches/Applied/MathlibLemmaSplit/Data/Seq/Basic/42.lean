import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.map_surjective
    {f : α → β} (hf : Function.Surjective f) :
    Function.Surjective (Seq.map f) := by
  sorry
