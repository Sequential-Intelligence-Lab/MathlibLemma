import Mathlib

/-- A faithful functor reflects coseparators. -/
lemma IsCoseparator.of_reflects
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [Faithful F]
  {G : C} (hG : IsCoseparator (F.obj G)) :
  IsCoseparator G := by
  sorry
