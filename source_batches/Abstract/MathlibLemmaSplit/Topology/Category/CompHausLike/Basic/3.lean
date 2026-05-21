import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.toTop_injective (P : TopCat.{u} → Prop) :
    Function.Injective (fun X : CompHausLike P => (X : TopCat)) := by
  sorry
