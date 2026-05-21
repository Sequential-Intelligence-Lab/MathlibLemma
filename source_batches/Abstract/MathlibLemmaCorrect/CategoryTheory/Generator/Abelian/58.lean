import Mathlib

/-- A coseparator is a faithful object for the contravariant Yoneda embedding. -/
lemma IsCoseparator.faithful_coyoneda
  {C : Type*} [Category C]
  {G : C} (hG : IsCoseparator G) :
  Faithful (CategoryTheory.coyoneda.obj G) := by
  sorry
