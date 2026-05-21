import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 28. Dual vector is zero iff annihilates a dense subset and is bounded
lemma StrongDual.eq_zero_of_eq_on_dense {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {s : Set E} (hs : Dense s) {f : StrongDual 𝕜 E}
    (hzero : ∀ x ∈ s, f x = 0) :
    f = 0 := by
  sorry
