import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 24. LipschitzWith from bound of norm difference on sphere
lemma LipschitzWith_of_bound_sphere
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F}
    (hC : ∀ x y, (x - y) ∈ sphere 0 1 → dist (f x) (f y) ≤ C) :
    LipschitzWith C f := by
  sorry
