import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.compHausLikeToTop_forget
    (P : TopCat.{u} → Prop) :
    CompHausLike.compHausLikeToTop P =
      CategoryTheory.forget (CompHausLike P) := by
  sorry
