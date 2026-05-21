import Mathlib

/-- In a preadditive category, a separator is a detector. -/
lemma IsSeparator.isDetector'
  {C : Type*} [Category C] [Preadditive C]
  {G : C} (hG : IsSeparator G) :
  IsDetector G := by
  sorry
