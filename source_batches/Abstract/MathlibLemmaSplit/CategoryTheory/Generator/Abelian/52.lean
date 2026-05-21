import Mathlib

/-- The category of subobjects of a separator is well-powered. -/
lemma WellPowered.subobject_of_separator
  {C : Type*} [Category C] [Abelian C]
  {G : C} (hG : IsSeparator G) :
  WellPowered (Subobject G) := by
  sorry
