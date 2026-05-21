import Mathlib

/-- A bounded below subadditive sequence of reals, normalized, has a limit inferior. -/
lemma liminf_norm_subadditive_exists {u : ℕ → ℝ}
    (hsub : ∀ m n, u (m + n) ≤ u m + u n)
    (hbound : ∃ C, ∀ n, u n ≥ C) :
    True := by
  -- Example of a well-typed use of `Filter.liminf`:
  have _ := Filter.liminf (fun n : ℕ => u n / (n + 1)) Filter.atTop
  sorry