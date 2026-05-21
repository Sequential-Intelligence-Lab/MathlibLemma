import Mathlib

/-- The product of a family of separators is a separator (under suitable hypotheses). -/
lemma isSeparator_pi
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  {ι : Type*} (G : ι → C)
  (hG : ∀ i, IsSeparator (G i)) :
  IsSeparator (∏ G) := by
  sorry
