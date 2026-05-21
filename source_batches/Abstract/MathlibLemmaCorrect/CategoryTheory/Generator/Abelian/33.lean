import Mathlib

/-- Well-poweredness transfers along an equivalence of categories. -/
lemma wellPowered_of_equivalence
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F] [WellPowered C] :
  WellPowered D := by
  sorry
