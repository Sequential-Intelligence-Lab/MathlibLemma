import Mathlib

lemma OrthonormalBasis.fromOrthogonalSpanSingleton_orthonormal
    (n : ℕ) [Fact (finrank 𝕜 E = n + 1)] {v : E} (hv : v ≠ 0) :
    Orthonormal 𝕜 (OrthonormalBasis.fromOrthogonalSpanSingleton (E := E) n hv) := by
  sorry
