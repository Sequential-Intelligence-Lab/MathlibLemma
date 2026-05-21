import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 21. Dual vector extending on a line with prescribed bound
lemma exists_dual_vector_on_span_le_norm {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (x : E) (h : x ≠ 0) (c : 𝕜) :
    ∃ g : StrongDual 𝕜 E, g x = c ∧ ‖g‖ = ‖c‖ / ‖x‖ := by
  sorry
