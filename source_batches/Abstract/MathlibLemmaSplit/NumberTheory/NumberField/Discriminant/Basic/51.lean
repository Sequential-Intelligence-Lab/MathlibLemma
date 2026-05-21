import Mathlib

/-- A lemma stating that any number field with trivial unit group has small degree. -/
lemma finrank_le_of_finite_unit_group
    (K : Type*) [Field K] [NumberField K]
    [Finite (Units (𝓞 K))] :
    FiniteDimensional.finrank ℚ K ≤ 2 := by
  sorry
