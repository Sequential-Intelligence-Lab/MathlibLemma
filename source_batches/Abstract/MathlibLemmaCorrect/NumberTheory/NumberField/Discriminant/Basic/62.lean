import Mathlib

/-- A lower bound on the Minkowski bound in terms of `boundOfDiscrBdd`. -/
lemma minkowskiBound_one_le_boundOfDiscrBdd
    (K : Type*) [Field K] [NumberField K] (N : ℕ)
    (hN : |NumberField.discr K| ≤ N) :
    NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)
      ≤ hermiteTheorem.boundOfDiscrBdd N := by
  sorry
