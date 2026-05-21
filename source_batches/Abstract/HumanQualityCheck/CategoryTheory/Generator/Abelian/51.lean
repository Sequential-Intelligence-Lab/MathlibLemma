import Mathlib

open CategoryTheory

/-- A projective separator in the opposite category corresponds to an injective coseparator. -/
lemma projective_separator_op_iff_injective_coseparator
  {C : Type*} [Category C] (A : Abelian C)
  (G : C) :
  (Projective (Opposite.op G) ∧ IsSeparator (Opposite.op G)) ↔
  (Injective G ∧ IsCoseparator G) := by
  apply and_congr
  · rw [CategoryTheory.Injective.projective_iff_injective_op]
    let E := opOpEquivalence C
    constructor
    · intro h
      apply Injective.mk
      intros X Y f h_mono g
      haveI := h
      haveI := g
      haveI : Injective G := by
        exact Injective.instUnopOfProjectiveOpposite
      exact Injective.factors f h_mono
    · intro h
      apply Injective.mk
      intros X Y f f_epi g
      haveI := h
      haveI := g
      haveI : Injective (Opposite.op (Opposite.op G)) := by
        exact Injective.instUnopOfProjectiveOpposite
      exact Injective.factors f f_epi
  · rw [isSeparator_op_iff]
