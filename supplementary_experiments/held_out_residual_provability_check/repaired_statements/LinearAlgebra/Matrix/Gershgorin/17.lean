import Mathlib


variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]
lemma Finset.erase_image_injective
    {f : α → β} (hf : Function.Injective f)
    (s : Finset α) (a : α) :
    (s.erase a).image f = (s.image f).erase (f a) := by
  sorry
