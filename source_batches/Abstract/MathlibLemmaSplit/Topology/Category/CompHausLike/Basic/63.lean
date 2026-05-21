import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.hasEqualizers
    (P : TopCat.{u} → Prop) :
    CategoryTheory.Limits.HasEqualizers (CompHausLike P) := by
  sorry
