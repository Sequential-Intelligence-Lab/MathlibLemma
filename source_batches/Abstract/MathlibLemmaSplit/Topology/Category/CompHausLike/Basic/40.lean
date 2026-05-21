import Mathlib


universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/
lemma CompHausLike.const_not_epi_of_nonempty
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) [Nonempty T] [Nonempty S]
    (s : S) (h : ¬IsEmpty S) :
    ¬ Epi (CompHausLike.const (P := P) T (S := S) s) := by
  sorry

/-! ### IsClosedMap and closures / images -/
