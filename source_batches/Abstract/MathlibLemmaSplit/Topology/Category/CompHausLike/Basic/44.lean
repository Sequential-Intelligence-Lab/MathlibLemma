import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.isClosedMap_image_closed
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (C : Set X) (hC : IsClosed C) :
    IsClosed (f '' C) := by
  sorry

/-! ### Products and limits-style lemmas -/
