import Mathlib

/-- A product of coseparators is a coseparator in a preadditive category. -/
lemma isCoseparator_pi_preadditive
  {C : Type*} [Category C] [Preadditive C] [HasProducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsCoseparator (G i)) :
  IsCoseparator (∏ G) := by
  sorry
