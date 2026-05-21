import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isCobounded_image_coe_subtype [Bornology α]
    {p : α → Prop} {s : Set {x // p x}} (hs : IsCobounded s) :
    IsCobounded ((Subtype.val) '' s : Set α) := by
  sorry
