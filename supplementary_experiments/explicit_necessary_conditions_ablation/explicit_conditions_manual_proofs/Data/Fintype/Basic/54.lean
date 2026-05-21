import Mathlib

lemma Fintype.card_psigma_fixed {α : Type*} (β : α → Type*) [Fintype α]
    [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) = ∑ a, Fintype.card (β a) := by
  simpa using Fintype.card_sigma (α := β)
