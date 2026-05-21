import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 93. Approximation of Lipschitz function by smooth Lipschitz functions with same Lipschitz constant
lemma LipschitzWith.smooth_approx
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    ∃ (φ : ℕ → E → ℝ),
      (∀ n, ContDiff ℝ ⊤ (φ n)) ∧
      (∀ n, LipschitzWith C (φ n)) ∧
      (∀ x, Filter.Tendsto (fun n => φ n x) Filter.atTop (𝓝 (f x))) := by
  sorry
