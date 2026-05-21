import Mathlib

/-- Under an anti-equivalence, injective objects correspond to projective objects. -/
lemma Injective_iff_projective_of_op_equiv
  {C : Type*} [Category C] [Abelian C] :
  (∀ X : C, Injective X ↔ Projective (Opposite.op X)) := by
  sorry
