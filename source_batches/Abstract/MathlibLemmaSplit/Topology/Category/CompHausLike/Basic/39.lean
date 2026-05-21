import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.const_mono
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) (s : S) :
    Mono (CompHausLike.const (P := P) T (S := S) s) := by
  sorry
