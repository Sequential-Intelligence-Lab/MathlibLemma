import Mathlib

/-- A separator is a faithful object: `Hom(G, -)` is faithful. -/
lemma IsSeparator.faithful_hom
  {C : Type*} [Category C]
  {G : C} (hG : IsSeparator G) :
  Faithful (CategoryTheory.yoneda.obj G) := by
  sorry
