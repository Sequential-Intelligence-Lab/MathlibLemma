import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 100. LipschitzOnWith for restrictions of LipschitzWith to open subset
lemma LipschitzWith.lipschitzOnWith_of_isOpen
    {E F : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F}
    (hf : LipschitzWith C f) {s : Set E} (hs : IsOpen s) :
    LipschitzOnWith C f s := by
  sorry
