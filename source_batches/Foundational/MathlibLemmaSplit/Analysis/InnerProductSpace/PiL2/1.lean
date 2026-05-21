import Mathlib

lemma EuclideanSpace.inner_single_right_real {ι : Type*} [Fintype ι]
    (i : ι) (a : ℝ) (v : EuclideanSpace ℝ ι) :
    ⟪v, EuclideanSpace.single i a⟫_ℝ = v i * a := by
  sorry
