import Mathlib

lemma OrthonormalBasis.map_equiv_repr (b : OrthonormalBasis ι 𝕜 E)
    (L : E ≃ₗᵢ[𝕜] E) :
    (b.map L).repr = b.repr.trans L.toLinearIsometry.symm := by
  sorry
