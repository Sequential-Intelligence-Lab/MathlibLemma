import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.isClosedMap_image_closure_subset
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (A : Set X) :
    closure (f '' A) ⊆ f '' closure A := by
  sorry
