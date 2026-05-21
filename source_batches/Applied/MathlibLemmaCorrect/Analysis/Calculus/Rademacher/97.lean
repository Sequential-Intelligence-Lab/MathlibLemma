import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 98. Lipschitz constant stability under uniform convergence
lemma lipschitz_limit_of_uniform_limit
    {E F : Type*}
    [PseudoMetricSpace E] [PseudoMetricSpace F]
    {C : ℝ≥0} {fₙ : ℕ → E → F} {f : E → F}
    (hC : ∀ n, LipschitzWith C (fₙ n))
    (hconv : TendstoUniformly fₙ f Filter.atTop) :
    LipschitzWith C f := by
  sorry
