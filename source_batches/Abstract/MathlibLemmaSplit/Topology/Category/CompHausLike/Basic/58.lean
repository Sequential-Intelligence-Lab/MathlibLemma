import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.closedSubtype_mono
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (S : Set X) (hS : IsClosed S)
    (hP : P (TopCat.of S)) :
    Mono (CompHausLike.closedSubtype_inclusion (P := P) X S hS hP) := by
  sorry

/-! ### Quotients of `CompHausLike` -/
