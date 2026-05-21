import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.compHausLikeToTop_faithful_iff
    (P : TopCat.{u} → Prop)
    {X Y : CompHausLike P} (f g : X ⟶ Y) :
    (CompHausLike.compHausLikeToTop P).map f =
      (CompHausLike.compHausLikeToTop P).map g ↔ f = g := by
  sorry
