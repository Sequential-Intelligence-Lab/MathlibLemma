import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.totallyDisconnected_of_Profinite
    (X : CompHausLike (fun X => TotallyDisconnectedSpace X)) :
    TotallyDisconnectedSpace (X : TopCat) := by
  sorry
