import Mathlib

lemma OrthonormalBasis.subordinateOrthonormalBasis_span
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {V : ι → Submodule 𝕜 E} (hV : IsInternal V) (hn : finrank 𝕜 E = _)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ) :
    Submodule.span 𝕜 (Set.range (hV.subordinateOrthonormalBasis hn hV')) = ⊤ := by
  sorry
