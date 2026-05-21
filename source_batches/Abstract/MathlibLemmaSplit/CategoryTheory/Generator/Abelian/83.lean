import Mathlib

/-- In an abelian category, projective objects are closed under coproducts indexed by a small type. -/
lemma projective_small_sigma
  {C : Type*} [Category C] [Abelian C]
  {ι : Type v} [Small.{u} ι] (X : ι → C) (hX : ∀ i, Projective (X i))
  [HasCoproducts X] :
  Projective (∐ X) := by
  sorry
