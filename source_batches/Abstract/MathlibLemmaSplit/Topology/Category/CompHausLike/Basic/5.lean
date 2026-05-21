import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.compactSpace_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    CompactSpace X ↔ True := by
  -- uses `attribute [instance] is_compact`
  sorry
