import Mathlib

/-- A faithful functor reflects separators. -/
lemma IsSeparator.of_reflects
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [Faithful F]
  {G : C} (hG : IsSeparator (F.obj G)) :
  IsSeparator G := by
  sorry
