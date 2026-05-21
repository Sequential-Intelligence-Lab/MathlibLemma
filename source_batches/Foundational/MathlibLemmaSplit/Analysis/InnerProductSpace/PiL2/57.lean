import Mathlib

lemma Orthonormal.exists_orthonormalBasis_extension_index
    {ι : Type*} [Fintype ι] {v : ι → E} (hv : Orthonormal 𝕜 v) :
    ∃ b : OrthonormalBasis ι 𝕜 E, ⇑b = v := by
  sorry
