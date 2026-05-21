import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.isoOfBijective_hom
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf : Function.Bijective f) :
    ((CompHausLike.isoOfBijective (P := P) f hf).hom) = f := by
  sorry
