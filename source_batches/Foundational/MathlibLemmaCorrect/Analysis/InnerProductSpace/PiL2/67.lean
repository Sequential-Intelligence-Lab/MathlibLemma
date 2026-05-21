import Mathlib

lemma Pi.orthonormalBasis_span_eq
    {η : Type*} [Fintype η] {ι : η → Type*} [∀ i, Fintype (ι i)]
    {E : η → Type*} [∀ i, NormedAddCommGroup (E i)]
    [∀ i, InnerProductSpace 𝕜 (E i)]
    (B : ∀ i, OrthonormalBasis (ι i) 𝕜 (E i)) :
    Submodule.span 𝕜 (Set.range (Pi.orthonormalBasis B)) = ⊤ := by
  sorry
