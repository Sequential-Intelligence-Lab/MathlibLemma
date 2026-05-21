import Mathlib

lemma LinearIsometry.extend_unique
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] {S : Submodule 𝕜 V}
    (L : S →ₗᵢ[𝕜] V)
    (M : V →ₗᵢ[𝕜] V)
    (hM : ∀ x : S, M x = L x) :
    M = L.extend := by
  sorry
