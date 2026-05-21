import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.prod_obj
    (P : TopCat.{u} → Prop)
    (X Y : CompHausLike P)
    (hP : P ((X.toTop ⨯ Y.toTop))) :
    ∃ Z : CompHausLike P, (Z : TopCat) = (X.toTop ⨯ Y.toTop) := by
  sorry
