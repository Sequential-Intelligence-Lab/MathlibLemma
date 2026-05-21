import Mathlib

lemma OrthonormalBasis.subordinateOrthonormalBasis_orthonormal
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {V : ι → Submodule 𝕜 E} (hV : IsInternal V) (hn : finrank 𝕜 E = _)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ) :
    Orthonormal 𝕜 (hV.subordinateOrthonormalBasis hn hV') := by
  sorry
