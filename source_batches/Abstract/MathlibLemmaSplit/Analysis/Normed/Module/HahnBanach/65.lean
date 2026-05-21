import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 66. Norm of dual basis vector equals reciprocal of vector norm
lemma Basis.dual_strongDual_norm {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {ι : Type*} (b : Basis ι 𝕜 E)
    (b' : ι → StrongDual 𝕜 E)
    (hdual : ∀ i j, b' i (b j) = if i = j then 1 else 0)
    (i : ι) :
    ‖b' i‖ = ‖(b i)‖⁻¹ := by
  sorry
