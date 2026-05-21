import Mathlib

lemma Fintype.card_psigma {α : Type*} (β : α → Type*) [Fintype α]
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma' β) = ∑ a, Fintype.card (β a) := by
  sorry
