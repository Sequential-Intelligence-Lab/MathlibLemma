import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_image_const [Bornology α β]
    (b : α) :
    IsBounded (Set.range (fun _ : β => b)) := by
  sorry
