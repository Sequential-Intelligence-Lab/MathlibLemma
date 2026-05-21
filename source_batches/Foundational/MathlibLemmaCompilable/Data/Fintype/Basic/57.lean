import Mathlib

lemma Multiset.map_univ_val_injective {α β} [Fintype α] [Fintype β]
    (f : α → β) (hf : Function.Injective f) :
    Multiset.map f (Finset.univ : Finset α).val =
      (Finset.univ : Finset α).val.map f := by
  sorry
