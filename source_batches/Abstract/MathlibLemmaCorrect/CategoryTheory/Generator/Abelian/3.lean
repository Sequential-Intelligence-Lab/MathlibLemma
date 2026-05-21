import Mathlib

/-- A cogenerator which is projective is a projective separator
in a cocomplete abelian category with enough projectives. -/
lemma IsCogenerator.projective_isSeparator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  {G : C} (hG : IsCogenerator G) [Projective G] :
  IsSeparator G := by
  sorry
