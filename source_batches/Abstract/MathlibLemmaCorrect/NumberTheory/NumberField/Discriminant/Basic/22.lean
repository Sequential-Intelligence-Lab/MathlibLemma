import Mathlib

/-- A simplification lemma for the covolume of the unit ideal lattice. -/
lemma covolume_idealLattice_one
    (K : Type*) [Field K] [NumberField K] :
    ZLattice.covolume (NumberField.mixedEmbedding.idealLattice K (1 : _)) =
      ZLattice.covolume (NumberField.mixedEmbedding.integerLattice K) := by
  sorry
