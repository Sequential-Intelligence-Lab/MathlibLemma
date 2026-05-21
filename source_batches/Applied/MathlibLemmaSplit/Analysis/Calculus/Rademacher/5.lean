import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 6. LipschitzWith of composition with a biLipschitz homeomorphism on domain
lemma LipschitzWith.comp_left_homeomorph
    {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [PseudoMetricSpace F] [PseudoMetricSpace G]
    {C : ℝ≥0} {f : F → G} (hf : LipschitzWith C f)
    (hE : E ≃ₜ F) :
    LipschitzWith (C * ⟨hE.lipschitz.constant, by exact_mod_cast trivial⟩)
      (f ∘ hE) := by
  sorry
