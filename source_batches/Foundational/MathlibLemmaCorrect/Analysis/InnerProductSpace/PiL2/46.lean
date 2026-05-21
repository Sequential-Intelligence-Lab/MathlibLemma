import Mathlib

lemma OrthonormalBasis.inner_finset_sum_left (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) (x : E) :
    ⟪∑ i in s, a i • b i, x⟫ =
      ∑ i in s, a i * ⟪b i, x⟫ := by
  sorry
