import Mathlib

/-- A bound on the discriminant of the Hilbert class field in terms of the discriminant
of the base field and the class number. -/
lemma discr_hilbertClassField_le
    (K : Type*) [Field K] [NumberField K] :
    ∀ (L : Type*) [Field L] [NumberField L]
      [Algebra ℚ K] [Algebra ℚ L] [IsScalarTower ℚ K L],
      True := by
  -- Placeholder for a more precise statement.
  sorry
