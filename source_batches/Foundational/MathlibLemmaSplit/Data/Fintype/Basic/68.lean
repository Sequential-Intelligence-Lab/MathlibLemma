import Mathlib

lemma Fintype.card_eq_iff_bijective {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β) :
    Fintype.card α = Fintype.card β ↔ Function.Bijective f := by
  classical
  sorry
