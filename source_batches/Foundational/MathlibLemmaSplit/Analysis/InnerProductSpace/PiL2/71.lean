import Mathlib

lemma OrthonormalBasis.fromOrthogonalSpanSingleton_span
    (n : ℕ) [Fact (finrank 𝕜 E = n + 1)] {v : E} (hv : v ≠ 0) :
    Submodule.span 𝕜
      (Set.range (OrthonormalBasis.fromOrthogonalSpanSingleton (E := E) n hv)) = ⊤ := by
  sorry
