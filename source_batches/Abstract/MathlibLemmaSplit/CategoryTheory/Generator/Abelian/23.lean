import Mathlib

/-- The opposite of a projective object is injective. -/
lemma Projective.op_injective
  {C : Type*} [Category C] [Abelian C]
  (X : C) [Projective X] :
  Injective (Opposite.op X) := by
  sorry
