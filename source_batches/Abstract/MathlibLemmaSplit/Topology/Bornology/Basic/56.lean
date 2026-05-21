import Mathlib


variable {α β γ ι κ : Type*}

open Set Filter Bornology
lemma Bornology.isBounded_of_finite_subtype [Bornology α]
    {p : α → Prop} [Fintype {x // p x}] :
    IsBounded {x | p x} := by
  sorry
