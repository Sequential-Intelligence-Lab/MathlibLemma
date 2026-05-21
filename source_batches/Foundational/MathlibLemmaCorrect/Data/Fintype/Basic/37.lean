import Mathlib

lemma Fintype.card_subtype_le (α : Type*) [Fintype α]
    (p : α → Prop) [DecidablePred p] :
    Fintype.card {x // p x} ≤ Fintype.card α := by
  sorry
