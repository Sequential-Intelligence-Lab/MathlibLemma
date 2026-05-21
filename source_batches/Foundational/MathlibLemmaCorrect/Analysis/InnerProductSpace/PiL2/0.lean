import Mathlib

lemma EuclideanSpace.inner_single_left_real {ι : Type*} [Fintype ι]
    (i : ι) (a : ℝ) (v : EuclideanSpace ℝ ι) :
    ⟪EuclideanSpace.single i a, v⟫_ℝ = a * v i := by
  sorry
