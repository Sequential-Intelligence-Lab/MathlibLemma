import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 73. Product Lipschitz constant for pair of Lipschitz functions
lemma LipschitzWith.prod_mk
    {E F G : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F] [PseudoMetricSpace G]
    {C₁ C₂ : ℝ≥0} {f : E → F} {g : E → G}
    (hf : LipschitzWith C₁ f) (hg : LipschitzWith C₂ g) :
    LipschitzWith (max C₁ C₂) (fun x => (f x, g x)) := by
  sorry
