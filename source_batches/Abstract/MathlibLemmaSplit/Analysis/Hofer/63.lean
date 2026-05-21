import Mathlib

/-- If `f : ℝ → ℝ` is locally Lipschitz and globally bounded on `ℝ`, then it is globally
Lipschitz. -/
lemma Lipschitz_of_locally_Lipschitz_bounded
    {f : ℝ → ℝ}
    (hloc : ∀ x, ∃ r K, 0 < r ∧ 0 ≤ K ∧ ∀ {y z}, |y - x| < r → |z - x| < r →
        |f y - f z| ≤ K * |y - z|)
    (hbd : ∃ M, ∀ x, |f x| ≤ M) :
    ∃ K, LipschitzWith K f := by
  sorry
