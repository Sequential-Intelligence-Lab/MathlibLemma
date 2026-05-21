import Mathlib

/-- If the discriminant of a number field is small, then its degree is also small. -/
lemma finrank_le_of_abs_discr_le
    (K : Type*) [Field K] [NumberField K]
    {N : ℕ} (hN : |NumberField.discr K| ≤ N) :
    FiniteDimensional.finrank ℚ K ≤ hermiteTheorem.rankOfDiscrBdd N := by
  sorry
