import Mathlib

/-- Non-positivity of the discriminant for imaginary quadratic fields. -/
lemma discr_neg_of_imaginary_quadratic
    (K : Type*) [Field K] [NumberField K] [NumberField.IsTotallyComplex K]
    (hdeg : FiniteDimensional.finrank ℚ K = 2) :
    NumberField.discr K < 0 := by
  sorry
