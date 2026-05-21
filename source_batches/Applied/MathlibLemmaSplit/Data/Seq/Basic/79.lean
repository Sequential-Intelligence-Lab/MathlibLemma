import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.toList_injective
    {s t : Seq α} {hs : s.Terminates} {ht : t.Terminates}
    (h : Seq.toList s hs = Seq.toList t ht) :
    s = t := by
  sorry
