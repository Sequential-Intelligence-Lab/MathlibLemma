import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.image_eq_setOf_mem
    (s : Seq α) (p : α → Prop) :
    {x | x ∈ s ∧ p x} =
      Set.range (fun n => if h : ∃ x, s.get? n = some x ∧ p x then Classical.choose h else
        (Classical.choice ⟨Classical.choice (Classical.propDecidable (True)), True.intro trivial⟩)) := by
  sorry
