import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.forget_reflects_isIso_iff
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget (CompHausLike P)).map f) ↔ IsIso f := by
  sorry
