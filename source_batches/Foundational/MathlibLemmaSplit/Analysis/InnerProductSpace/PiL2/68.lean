import Mathlib

lemma DirectSum.IsInternal.collectedOrthonormalBasis_orthonormal
    {ι : Type*} [DecidableEq ι] {V : ι → Submodule 𝕜 E}
    (hV : IsInternal V)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ)
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (v_family : ∀ i, OrthonormalBasis (α i) 𝕜 (V i)) :
    Orthonormal 𝕜 (hV.collectedOrthonormalBasis hV' v_family) := by
  sorry
