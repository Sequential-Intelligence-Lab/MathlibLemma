import Mathlib

universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy where
  X : Type

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
def CompHausLike.closedSubtype
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (S : Set X.toTop) (hS : IsClosed S)
    (hP : P (TopCat.of S)) :
    CompHausLike P := by
  -- object representing a closed subset with subspace topology
  sorry