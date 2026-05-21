import Mathlib

lemma EuclideanSpace.single_inner_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) (v : EuclideanSpace 𝕜 ι) :
    ⟪EuclideanSpace.single i a, v⟫ = conj a * v i := by
  sorry
