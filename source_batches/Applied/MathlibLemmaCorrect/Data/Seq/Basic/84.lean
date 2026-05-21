import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.toList_multiset_eq
    (s : Seq α) (hs : s.Terminates) :
    (Seq.toList s hs).toMultiset =
      {x // x ∈ s}.map ⟨Subtype.val, by intro; simp⟩ := by
  sorry
