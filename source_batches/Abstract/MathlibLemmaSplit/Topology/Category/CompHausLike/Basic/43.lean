import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.image_compact_isClosed
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (K : Set X) (hK : IsCompact K) :
    IsClosed (f '' K) := by
  sorry
