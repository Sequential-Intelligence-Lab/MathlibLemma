import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.forget_full_iff
    (P : TopCat.{u} → Prop) :
    (CategoryTheory.forget (CompHausLike P)).Full ↔
    (∀ X Y, True) := by
  -- placeholder for some characterization
  sorry

/-! ### Subtype / closed subsets as `CompHausLike` -/
