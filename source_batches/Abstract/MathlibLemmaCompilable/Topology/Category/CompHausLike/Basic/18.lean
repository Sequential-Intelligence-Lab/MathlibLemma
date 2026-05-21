import Mathlib

universe u v w

open CategoryTheory

variable {P P' P'' : TopCat.{u} → Prop}

/-! A dummy structure to ensure the file parses properly. -/
structure Dummy where
  X : Type u

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.toCompHausLike_id
    (P : TopCat.{u} → Prop) :
    CompHausLike.toCompHausLike (P := P) (P' := P)
      (fun X h => h) = 𝟭 (CompHausLike P) := by
  sorry