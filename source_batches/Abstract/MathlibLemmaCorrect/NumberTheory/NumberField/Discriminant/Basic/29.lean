import Mathlib

/-- If a number field has discriminant bounded by a fixed `N`, its Minkowski bound for the
unit ideal is also bounded by a function of `N`. -/
lemma minkowskiBound_one_le_of_discr_le
    (K : Type*) [Field K] [NumberField K] {N : ℕ}
    (hK : |NumberField.discr K| ≤ N) :
    NumberField.minkowskiBound K (1 : (FractionalIdeal (𝓞 K)⁰ K)ˣ)
      ≤ Real.sqrt N * (2 : ℝ) ^ (hermiteTheorem.rankOfDiscrBdd N) := by
  sorry
