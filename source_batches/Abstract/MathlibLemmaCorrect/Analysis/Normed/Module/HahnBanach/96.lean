import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 97. StrongDual maps Cauchy sequences to Cauchy sequences
lemma StrongDual.map_cauchy {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    {u : ℕ → E} (hu : CauchySeq u) (f : StrongDual 𝕜 E) :
    CauchySeq (fun n => f (u n)) := by
  sorry
