import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 81. Existence of extension with controlled defect on complement
lemma exists_extension_with_small_on_complement {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 p) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : StrongDual 𝕜 E, (∀ x : p, g x = f x) ∧
      ∀ x ∈ pᗮ, ‖g x‖ ≤ ε * ‖x‖ := by
  sorry
