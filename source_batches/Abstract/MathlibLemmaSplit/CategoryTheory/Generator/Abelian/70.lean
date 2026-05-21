import Mathlib

/-- In an abelian category, if every object is injective, the category is semisimple. -/
lemma semisimple_of_all_injective
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, Injective X) :
  Semisimple C := by
  sorry
