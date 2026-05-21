import Mathlib

/-- A bound for the covolume of the integer lattice in terms of the discriminant. -/
lemma covolume_integerLattice_le_sqrt_abs_discr
    (K : Type*) [Field K] [NumberField K] :
    ZLattice.covolume (NumberField.mixedEmbedding.integerLattice K)
      ≤ Real.sqrt (|NumberField.discr K|) := by
  sorry
