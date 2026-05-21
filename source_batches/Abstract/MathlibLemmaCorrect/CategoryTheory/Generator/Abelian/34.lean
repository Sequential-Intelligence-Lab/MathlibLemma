import Mathlib

/-- Co-well-poweredness transfers along an equivalence of categories. -/
lemma coWellPowered_of_equivalence
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F] [CoWellPowered C] :
  CoWellPowered D := by
  sorry
