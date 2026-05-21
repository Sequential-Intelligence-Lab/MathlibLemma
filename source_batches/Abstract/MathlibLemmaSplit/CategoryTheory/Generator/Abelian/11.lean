import Mathlib

/-- In an abelian category with enough projectives, every object admits an epimorphism
from a projective separator. -/
lemma exists_epi_from_projective_separator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  (G : C) (hG : IsCoseparator G) (X : C) :
  ∃ (P : C) (hP : Projective P) (hS : IsSeparator P) (f : P ⟶ X), Epi f := by
  sorry
