import Mathlib

lemma Fintype.card_sigma {α : Type*} [Fintype α] (β : α → Type*)
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = ∑ a, Fintype.card (β a) := by
  sorry
