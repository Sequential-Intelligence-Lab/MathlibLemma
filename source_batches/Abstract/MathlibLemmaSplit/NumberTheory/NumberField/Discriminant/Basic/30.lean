import Mathlib

/-- If a number field has degree at most `D`, then its Hermite lower bound on the discriminant
is bounded below by a uniform constant depending only on `D`. -/
lemma abs_discr_ge_const_of_rank_le
    (K : Type*) [Field K] [NumberField K] {D : ℕ}
    (hD : FiniteDimensional.finrank ℚ K ≤ D)
    (hDpos : 1 < D) :
    (4 / 9 : ℝ) * (3 * Real.pi / 4) ^ D ≤ |NumberField.discr K| := by
  sorry
