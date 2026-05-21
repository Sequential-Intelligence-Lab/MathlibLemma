import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 74. LipschitzWith of evaluation map for a bounded family
lemma lipschitzWith_eval_family
    {ι E F : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F]
    (u : ι → E → F) (C : ℝ≥0)
    (hu : ∀ i, LipschitzWith C (u i)) :
    LipschitzWith C (fun p : ι × E => u p.1 p.2) := by
  sorry
