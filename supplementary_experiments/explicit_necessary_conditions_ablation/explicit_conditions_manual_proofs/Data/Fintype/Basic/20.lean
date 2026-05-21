import Mathlib

lemma Fintype.card_psigma_prop_right_fixed2 {α : Type*} (β : α → Type*)
    [Fintype α] [∀ a, Fintype (β a)] :
    Fintype.card (Sigma β) =
      Fintype.card {p : Σ a : α, β a // True} := by
  simpa using Fintype.card_subtype_True (p := fun _ : Sigma β => True)
