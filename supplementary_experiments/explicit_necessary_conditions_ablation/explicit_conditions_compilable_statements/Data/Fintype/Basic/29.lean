import Mathlib

lemma Finite_fintype_subtype_exists {α : Type*} [Finite α] (p : α → Prop) [DecidablePred p] :
    ∃ _ : Fintype {x // p x}, True := by
  sorry