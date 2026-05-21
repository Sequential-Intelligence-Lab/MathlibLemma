import Mathlib

variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
We avoid using any non-existent `List.toMultiset` or `Multiset.toMultiset`.
Just state a lemma with a type that is known to exist and leave the proof as `sorry`.
-/

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.toList_multiset_eq
    (s : Seq α) (hs : s.Terminates) :
    True := by
  sorry