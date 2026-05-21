import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 62. LipschitzWith into ℝ^n implies componentwise Lipschitz
lemma LipschitzWith.comp_proj
    {E : Type*}
    [PseudoMetricSpace E]
    {n : ℕ} {C : ℝ≥0} {f : E → EuclideanSpace ℝ (Fin n)}
    (hf : LipschitzWith C f) (i : Fin n) :
    LipschitzWith C (fun x => (f x) i) := by
  sorry
