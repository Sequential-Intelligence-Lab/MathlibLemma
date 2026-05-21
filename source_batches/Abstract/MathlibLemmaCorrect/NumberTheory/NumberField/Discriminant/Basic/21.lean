import Mathlib

/-- The covolume of the ideal lattice scales by the absolute norm of the ideal. -/
lemma covolume_idealLattice_eq_absNorm_mul_covolume
    (K : Type*) [Field K] [NumberField K]
    (I : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    ZLattice.covolume (NumberField.mixedEmbedding.idealLattice K I)
      = (FractionalIdeal.absNorm (I : FractionalIdeal (𝓞 K)⁰ K) : ℝ)
        * ZLattice.covolume (NumberField.mixedEmbedding.integerLattice K) := by
  sorry
