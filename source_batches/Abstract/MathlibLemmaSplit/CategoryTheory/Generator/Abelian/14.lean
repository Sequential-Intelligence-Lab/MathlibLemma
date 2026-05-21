import Mathlib

/-- In an abelian category, the zero object is both injective and projective
iff the category is semisimple (one direction). -/
lemma zero_injective_of_semisimple
  {C : Type*} [Category C] [Abelian C]
  (h : ∀ X : C, IsSplittingIdempotent (𝟙 X)) :
  Injective (0 : C) := by
  sorry
