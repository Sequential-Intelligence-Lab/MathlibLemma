import Mathlib

lemma Finset.erase_image_injective
    {α β : Type*} [DecidableEq α] [DecidableEq β]
    {f : α → β} (hf : Function.Injective f)
    (s : Finset α) (a : α) :
    (s.erase a).image f = (s.image f).erase (f a) := by
  sorry