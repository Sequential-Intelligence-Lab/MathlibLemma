import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 71. LipschitzWith of distance to graph of Lipschitz function
lemma lipschitzWith_dist_graph
    {E F : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f) :
    LipschitzWith (max 1 C)
      (fun p : E × F => dist p (Set.graph f)) := by
  sorry
