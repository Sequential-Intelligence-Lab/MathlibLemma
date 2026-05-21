import Mathlib

lemma Fintype.card_fun {α β : Type*} [Fintype α] [Fintype β] :
    Fintype.card (α → β) = (Fintype.card β)^(Fintype.card α) := by
  sorry
