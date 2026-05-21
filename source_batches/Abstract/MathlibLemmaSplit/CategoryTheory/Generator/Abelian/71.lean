import Mathlib

/-- In an abelian category, if every object is projective, the category is semisimple. -/
lemma semisimple_of_all_projective
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, Projective X) :
  Semisimple C := by
  sorry
