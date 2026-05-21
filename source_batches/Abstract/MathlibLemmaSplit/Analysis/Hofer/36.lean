import Mathlib

/-- A nonnegative submartingale (in a purely measure-free sense of conditional expectation
inequality) has nondecreasing expectations. (Schematic statement without measures.) -/
lemma expectation_mono_of_submartingale
    (X : ℕ → ℝ) (E : ℕ → ℝ → ℝ)
    (hsub : ∀ n x, E n (X (n+1)) ≥ X n)
    (hlin : ∀ n, IsLinearMap ℝ (E n)) :
    ∀ n, E n (X n) ≤ E (n+1) (X (n+1)) := by
  sorry
