import Mathlib

lemma Orthonormal.exists_orthonormalBasis_extension_subtype
    {s : Set E} (hv : Orthonormal 𝕜 ((↑) : s → E)) :
    ∃ (t : Finset E) (b : OrthonormalBasis t 𝕜 E),
      s ⊆ t ∧ (∀ x ∈ s, b ⟨x, by intro hx; exact ?_⟩ = x) := by
  sorry
