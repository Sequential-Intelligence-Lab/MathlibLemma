import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.hasProp_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    CompHausLike.HasProp P X ↔ True := by
  sorry

/-! ### Interaction with `CompHausLike.of` and `HasProp` -/
