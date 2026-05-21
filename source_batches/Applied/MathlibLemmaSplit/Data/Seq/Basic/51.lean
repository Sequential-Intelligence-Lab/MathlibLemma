import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.length'_join_le
    (S : Seq (Seq1 α)) :
    (Seq.join S).length' ≤ (Seq.map (fun s : Seq1 α => (s.2 : Seq α).length') S).length' := by
  sorry
