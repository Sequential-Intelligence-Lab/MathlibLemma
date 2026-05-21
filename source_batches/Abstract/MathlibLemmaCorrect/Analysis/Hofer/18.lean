import Mathlib

/-- A bounded below subadditive sequence of reals, normalized, has a limit inferior. -/
lemma liminf_norm_subadditive_exists {u : ℕ → ℝ}
    (hsub : ∀ m n, u (m + n) ≤ u m + u n)
    (hbound : ∃ C, ∀ n, u n ≥ C) :
    ∃ L, Filter.liminf atTop (fun n => u n / (n+1)) ≠ ⊥ := by
  sorry
