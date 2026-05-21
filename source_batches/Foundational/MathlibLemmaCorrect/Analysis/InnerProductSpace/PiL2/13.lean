import Mathlib

lemma EuclideanSpace.inner_real_eq_sum_mul {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace ℝ ι) :
    ⟪x, y⟫_ℝ = ∑ i, x i * y i := by
  sorry
