import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.map_bijective
    {f : α → β} (hf : Function.Bijective f) :
    Function.Bijective (Seq.map f) := by
  sorry
