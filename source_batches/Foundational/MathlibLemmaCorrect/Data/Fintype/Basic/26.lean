import Mathlib

lemma Fintype.card_quotient_le_of_surjective [Fintype α] [Fintype β]
    (f : α → β) (h : Function.Surjective f) :
    Fintype.card (Quot β) ≤ Fintype.card α := by
  sorry
