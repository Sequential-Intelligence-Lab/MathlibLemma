import Mathlib

/-- A coproduct of separators is a separator in a preadditive category. -/
lemma isSeparator_sigma_preadditive
  {C : Type*} [Category C] [Preadditive C] [HasCoproducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsSeparator (G i)) :
  IsSeparator (∐ G) := by
  sorry
