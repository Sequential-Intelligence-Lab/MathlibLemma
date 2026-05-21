import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 75. Lipschitz with respect to product metric if Lipschitz in each variable separately with uniform constant
lemma lipschitzWith_of_partial
    {E F G : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F] [PseudoMetricSpace G]
    {C : ℝ≥0} {f : E × F → G}
    (hf1 : ∀ y, LipschitzWith C (fun x => f (x, y)))
    (hf2 : ∀ x, LipschitzWith C (fun y => f (x, y))) :
    LipschitzWith (2 * C) f := by
  sorry
