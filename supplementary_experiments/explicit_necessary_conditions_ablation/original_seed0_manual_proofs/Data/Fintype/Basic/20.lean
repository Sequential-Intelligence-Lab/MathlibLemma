import Mathlib

lemma Fintype.card_psigma_prop_right {α : Type*} {β : α → Prop}
    [∀ a, Decidable (β a)] [Fintype α] :
    Fintype.card {p : {a : α // β a} // True} =
      Fintype.card {a : α // β a} := by
  simpa using (Fintype.card_subtype_true (α := {a : α // β a}))
