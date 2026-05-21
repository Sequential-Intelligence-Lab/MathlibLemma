import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 47. StrongDual extension is unique when norm is minimal
lemma StrongDual.unique_min_norm_extension {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 p)
    {g₁ g₂ : StrongDual 𝕜 E}
    (hg₁ : ∀ x : p, g₁ x = f x)
    (hg₂ : ∀ x : p, g₂ x = f x)
    (hmin₁ : ∀ h, (∀ x : p, h x = f x) → ‖g₁‖ ≤ ‖h‖)
    (hmin₂ : ∀ h, (∀ x : p, h x = f x) → ‖g₂‖ ≤ ‖h‖) :
    g₁ = g₂ := by
  sorry
