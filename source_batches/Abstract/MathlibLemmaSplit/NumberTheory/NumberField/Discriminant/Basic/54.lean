import Mathlib

/-- The covolume of the mixed embedding ideal lattice is multiplicative in the ideal. -/
lemma covolume_idealLattice_mul
    (K : Type*) [Field K] [NumberField K]
    (I J : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    ZLattice.covolume (NumberField.mixedEmbedding.idealLattice K (I * J))
      = (ZLattice.covolume (NumberField.mixedEmbedding.idealLattice K I))
        * (ZLattice.covolume (NumberField.mixedEmbedding.idealLattice K J)) := by
  sorry
