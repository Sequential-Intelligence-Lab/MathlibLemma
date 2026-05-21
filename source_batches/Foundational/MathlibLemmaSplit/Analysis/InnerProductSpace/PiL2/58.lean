import Mathlib

lemma OrthonormalBasis.reindex_std
    (b : OrthonormalBasis ι 𝕜 E) [Fintype ι] :
    ∃ e : ι ≃ Fin (finrank 𝕜 E),
      (b.reindex e) = stdOrthonormalBasis 𝕜 E := by
  sorry
