import Mathlib

/-- Subobjects of `op X` are equivalent to quotient objects of `X` in an abelian category. -/
lemma subobject_op_equiv_quotient
  {C : Type*} [Category C] [Abelian C]
  (X : C) :
  Nonempty (Subobject (Opposite.op X) ≃ QuotObj X) := by
  sorry
