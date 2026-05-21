import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 88. LipschitzWith of composition with scalar multiplication by bounded function
lemma LipschitzWith.comp_smul_bound
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f)
    (g : E → ℝ) (hg : ∀ x, ‖g x‖ ≤ 1) :
    LipschitzWith C (fun x => f (g x • x)) := by
  sorry
