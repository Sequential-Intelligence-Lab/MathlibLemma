import Mathlib

/-- In an abelian category, if there exists a projective coseparator, then the category has enough
projectives. -/
lemma enoughProjectives_of_projective_coseparator
  {C : Type*} [Category C] [Abelian C] [HasColimits C]
  (G : C) [Projective G] (hG : IsCoseparator G) :
  EnoughProjectives C := by
  sorry
