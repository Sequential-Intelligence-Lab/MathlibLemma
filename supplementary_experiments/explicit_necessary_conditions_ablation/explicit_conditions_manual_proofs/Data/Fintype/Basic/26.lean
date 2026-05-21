import Mathlib

lemma Fintype_card_quotient_le_of_surjective_fixed_new'
    {α β : Type _} [Fintype α] [Setoid β] [Fintype (Quot (r := (inferInstance : Setoid β)))]
    (f : α → β) (h : Function.Surjective f) :
    Fintype.card (Quot (r := (inferInstance : Setoid β))) ≤ Fintype.card α := by
  classical
  let s : Setoid β := inferInstance
  let q : β → Quotient s := Quotient.mk''
  have hq : Function.Surjective q := Quotient.mk''_surjective
  have hsurj : Function.Surjective (q ∘ f) := hq.comp h
  exact Fintype.card_le_of_surjective (q ∘ f) hsurj
