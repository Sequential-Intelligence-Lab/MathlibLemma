import Mathlib

/-- The image of the integer lattice under the mixed embedding is a full rank lattice in `ℝ^n`. -/
lemma integerLattice_fullRank
    (K : Type*) [Field K] [NumberField K] :
    (NumberField.mixedEmbedding.integerLattice K).rank
      = FiniteDimensional.finrank ℚ K := by
  sorry
