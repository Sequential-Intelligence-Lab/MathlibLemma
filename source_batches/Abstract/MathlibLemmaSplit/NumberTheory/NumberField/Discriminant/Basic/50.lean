import Mathlib

/-- A lemma relating the discriminant of `K` and the discriminant of its maximal totally real
subfield. -/
lemma discr_totallyReal_subfield_dvd
    (K : Type*) [Field K] [NumberField K] :
    ∀ (F : IntermediateField ℚ K),
      NumberField.IsTotallyReal F →
      NumberField.discr F ∣ NumberField.discr K := by
  sorry
