import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.toCompHausLike_id
    (P : TopCat.{u} → Prop) :
    CompHausLike.toCompHausLike (P := P) (P' := P)
      (fun X => id) = 𝟭 (CompHausLike P) := by
  sorry
