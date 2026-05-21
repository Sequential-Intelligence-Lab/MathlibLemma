import Mathlib

lemma EuclideanSpace.inner_eq_sum_mul_conj {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace 𝕜 ι) :
    ⟪x, y⟫ = ∑ i, x i * conj (y i) := by
  sorry
