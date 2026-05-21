import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 14. Lipschitz constant bound from supremum of difference quotient on compact set
lemma lipschitz_const_le_of_compact_difference_quotient
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [PseudoMetricSpace F]
    {s : Set E} (hs : IsCompact s) (f : E → F) :
    ∃ C : ℝ≥0, LipschitzOnWith C f s := by
  sorry
