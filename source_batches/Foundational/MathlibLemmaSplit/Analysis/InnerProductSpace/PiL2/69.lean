import Mathlib

lemma DirectSum.IsInternal.collectedOrthonormalBasis_span
    {ι : Type*} [DecidableEq ι] {V : ι → Submodule 𝕜 E}
    (hV : IsInternal V)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ)
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (v_family : ∀ i, OrthonormalBasis (α i) 𝕜 (V i)) :
    Submodule.span 𝕜 (Set.range (hV.collectedOrthonormalBasis hV' v_family)) = ⊤ := by
  sorry
