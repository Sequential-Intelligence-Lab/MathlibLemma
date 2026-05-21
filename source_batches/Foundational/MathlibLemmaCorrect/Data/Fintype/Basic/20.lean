import Mathlib

lemma Fintype.card_psigma_prop_right {α : Type*} {β : α → Prop}
    [∀ a, Decidable (β a)] [Fintype α] :
    Fintype.card (Sigma' β) =
      Fintype.card {a : α // β a} := by
  sorry
