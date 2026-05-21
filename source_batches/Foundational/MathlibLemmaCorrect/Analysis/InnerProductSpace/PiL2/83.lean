import Mathlib

lemma OrthonormalBasis.sum_mul_inner (b : OrthonormalBasis ι 𝕜 E)
    (x y : E) :
    ∑ i, ⟪x, b i⟫ * ⟪b i, y⟫ = ⟪x, y⟫ := by
  sorry
