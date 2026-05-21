import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.finite_subtype_compact
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (s : Finset X) :
    IsCompact (s : Set X) := by
  sorry
