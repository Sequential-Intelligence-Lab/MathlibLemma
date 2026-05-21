import Mathlib

/-- An equivalence reflects separators. -/
lemma IsSeparator.of_isIso_inv_map
  {C D : Type*} [Category C] [Category D]
  (F : C ⥤ D) [IsIso F]
  {H : D} (hH : IsSeparator H) :
  IsSeparator ((inv F).obj H) := by
  sorry
