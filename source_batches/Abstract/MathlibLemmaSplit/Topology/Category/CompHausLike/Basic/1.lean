import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.ext_iff {P : TopCat.{u} → Prop} {X Y : CompHausLike P} :
    X = Y ↔ (X : TopCat) = (Y : TopCat) := by
  sorry
