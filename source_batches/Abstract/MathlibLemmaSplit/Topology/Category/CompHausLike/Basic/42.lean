import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.isClosedMap_preimage_closure_subset
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (B : Set Y) :
    f ⁻¹' closure B ⊆ closure (f ⁻¹' B) := by
  sorry
