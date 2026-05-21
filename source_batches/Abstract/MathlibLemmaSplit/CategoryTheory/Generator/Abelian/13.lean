import Mathlib

/-- In an abelian category, projective objects are closed under coproducts. -/
lemma projective_sigma
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  {ι : Type*} (X : ι → C) (hX : ∀ i, Projective (X i)) :
  Projective (∐ X) := by
  sorry
