import Mathlib

/-- In an abelian category, injective objects are closed under products indexed by a small type. -/
lemma injective_small_pi
  {C : Type*} [Category C] [Abelian C]
  {ι : Type v} [Small.{u} ι] (X : ι → C) (hX : ∀ i, Injective (X i))
  [HasProducts X] :
  Injective (∏ X) := by
  sorry
