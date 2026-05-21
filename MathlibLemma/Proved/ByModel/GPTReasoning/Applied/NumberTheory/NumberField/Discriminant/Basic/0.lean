import Mathlib

/-- The discriminant of `ℚ` as a number field is `1`. -/
lemma discr_rat : (NumberField.discr ℚ) = (1 : ℤ) := by
  simpa using NumberField.discr_rat