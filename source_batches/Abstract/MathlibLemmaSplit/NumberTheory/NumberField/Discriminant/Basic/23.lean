import Mathlib

/-- A characterization of the Minkowski bound in terms of the integer lattice covolume. -/
lemma minkowskiBound_eq_covolume
    (K : Type*) [Field K] [NumberField K] :
    NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)
      = (Real.pi : ℝ) ^ (NumberField.nrComplexPlaces K)
        * (ZLattice.covolume (NumberField.mixedEmbedding.integerLattice K)) := by
  sorry
