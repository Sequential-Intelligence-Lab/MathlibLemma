import Mathlib

/-- A bound on the class number in terms of discriminant and regulator. -/
lemma classNumber_le_c_discr_regulator
    (K : Type*) [Field K] [NumberField K] :
    ∃ C : ℝ, NumberField.classNumber K
      ≤ C * Real.sqrt (|NumberField.discr K|)
        * NumberField.regulator K := by
  sorry
