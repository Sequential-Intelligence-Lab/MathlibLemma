import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 72. Lipschitz regularity of nearest point projection onto graph of Lipschitz function
lemma lipschitzWith_nearestPoint_graph
    {E F : Type*}
    [InnerProductSpace ℝ E] [InnerProductSpace ℝ F]
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f) :
    ∃ C' : ℝ≥0, LipschitzWith C' (fun p : E × F => Classical.choice sorry) := by
  sorry
