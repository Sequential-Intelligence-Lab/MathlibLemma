import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.hasCoequalizers
    (P : TopCat.{u} → Prop) :
    CategoryTheory.Limits.HasCoequalizers (CompHausLike P) := by
  sorry
