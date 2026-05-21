import Mathlib

lemma OrthonormalBasis.comp_equiv (b : OrthonormalBasis ι 𝕜 E)
    (L : E ≃ₗᵢ[𝕜] E) :
    OrthonormalBasis.equiv b (b.map L) (Equiv.refl ι) = L := by
  sorry
