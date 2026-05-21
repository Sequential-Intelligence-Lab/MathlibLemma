import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.snd_continuous
    {P : TopCat.{u} → Prop}
    (X Y : CompHausLike P)
    (hP : P (X.toTop ⨯ Y.toTop)) :
    Continuous (fun p : (X.toTop ⨯ Y.toTop) => p.2) := by
  sorry

/-! ### Interaction with `Profinite`, `CompHaus`, etc. (as special cases of `P`) -/
