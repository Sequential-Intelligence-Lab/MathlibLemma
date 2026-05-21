import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 20. Lipschitz on union of two sets from LipschitzOnWith on each set with same constant
lemma LipschitzOnWith.union
    {E F : Type*} [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F} {s t : Set E}
    (hs : LipschitzOnWith C f s) (ht : LipschitzOnWith C f t) :
    LipschitzOnWith C f (s ∪ t) := by
  sorry
