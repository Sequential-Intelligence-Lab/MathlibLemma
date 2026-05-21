import Mathlib

lemma OrthonormalBasis.inner_finset_sum_right (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) (x : E) :
    ⟪x, ∑ i in s, a i • b i⟫ =
      ∑ i in s, conj (a i) * ⟪x, b i⟫ := by
  sorry
