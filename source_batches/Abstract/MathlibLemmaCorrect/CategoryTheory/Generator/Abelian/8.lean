import Mathlib

/-- The direct sum of a family of coseparators is a coseparator (under suitable hypotheses). -/
lemma isCoseparator_sigma
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsCoseparator (G i)) :
  IsCoseparator (∐ G) := by
  sorry
