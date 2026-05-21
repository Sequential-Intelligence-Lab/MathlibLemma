import Mathlib

lemma EuclideanSpace.inner_single_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) (v : EuclideanSpace 𝕜 ι) :
    ⟪v, EuclideanSpace.single i a⟫ = a * conj (v i) := by
  sorry
