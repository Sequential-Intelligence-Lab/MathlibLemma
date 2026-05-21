import Mathlib

/-- A bound for the regulator of a number field in terms of its discriminant. -/
lemma regulator_le_c_discr
    (K : Type*) [Field K] [NumberField K] :
    ∃ C : ℝ, NumberField.regulator K ≤ C * Real.log (Real.sqrt |NumberField.discr K|) := by
  sorry
