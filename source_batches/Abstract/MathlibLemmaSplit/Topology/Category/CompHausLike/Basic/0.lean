import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.ext {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (h : (X : TopCat) = (Y : TopCat)) : X = Y := by
  -- nontrivial because of structure fields and proof-irrelevance issues
  sorry
