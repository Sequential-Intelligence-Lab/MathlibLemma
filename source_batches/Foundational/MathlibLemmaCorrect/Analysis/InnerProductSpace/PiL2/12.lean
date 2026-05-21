import Mathlib

lemma EuclideanSpace.inner_eq_sum_conj_mul {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace 𝕜 ι) :
    ⟪x, y⟫ = ∑ i, conj (x i) * y i := by
  sorry
