import Mathlib

lemma Fintype.card_sum {α β : Type*} [Fintype α] [Fintype β] :
    Fintype.card (Sum α β) = Fintype.card α + Fintype.card β := by
  sorry
