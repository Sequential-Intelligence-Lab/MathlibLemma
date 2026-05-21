import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 21. Lipschitz on intersection with the same constant
lemma LipschitzOnWith.inter
    {E F : Type*} [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F} {s t : Set E}
    (hs : LipschitzOnWith C f s) :
    LipschitzOnWith C f (s ∩ t) := by
  sorry
