import Mathlib

lemma Fintype_card_quotient_le_of_surjective_fixed_new'
    {α β : Type _} [Fintype α] [Setoid β] [Fintype (Quot (r := (inferInstance : Setoid β)))]
    (f : α → β) (h : Function.Surjective f) :
    Fintype.card (Quot (r := (inferInstance : Setoid β))) ≤ Fintype.card α := by
  sorry