import Mathlib

/-- A bound on the product of all archimedean absolute values of an element in an ideal,
in terms of the Minkowski bound. -/
lemma product_archAbs_le_minkowskiBound
    (K : Type*) [Field K] [NumberField K]
    (I : (FractionalIdeal (𝓞 K)⁰ K)ˣ) :
    ∃ a ∈ (I : FractionalIdeal (𝓞 K)⁰ K),
      a ≠ 0 ∧
      ∏ w : NumberField.InfinitePlace K,
        ‖NumberField.InfinitePlace.abs (w) (a : K)‖
      ≤ NumberField.minkowskiBound K I := by
  sorry
