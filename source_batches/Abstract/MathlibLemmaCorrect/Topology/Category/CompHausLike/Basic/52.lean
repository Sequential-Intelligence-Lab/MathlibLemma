import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.extremallyDisconnected_of_Stonean
    (X : CompHausLike (fun X => ExtremallyDisconnected X)) :
    ExtremallyDisconnected (X : TopCat) := by
  sorry

/-! ### Reflects isomorphisms / forgetful functor lemmas -/
