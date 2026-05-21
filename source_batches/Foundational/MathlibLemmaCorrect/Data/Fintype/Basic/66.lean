import Mathlib

lemma Fintype.card_le_of_injective {α β : Type*} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Injective f) :
    Fintype.card α ≤ Fintype.card β := by
  classical
  sorry
