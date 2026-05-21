import Mathlib

lemma Fintype.card_eq_of_equiv {α β : Type*} [Fintype α] [Fintype β]
    (e : α ≃ β) :
    Fintype.card α = Fintype.card β := by
  simpa using Fintype.card_congr e
