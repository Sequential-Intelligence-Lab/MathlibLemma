import Mathlib

/-- In an abelian category with enough projectives, every object admits an essential
epimorphism from a projective object. -/
lemma exists_essential_epi_from_projective
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  (X : C) :
  ∃ (P : C) (hP : Projective P) (f : P ⟶ X), Epi f ∧ IsEssentialEpi f := by
  sorry
