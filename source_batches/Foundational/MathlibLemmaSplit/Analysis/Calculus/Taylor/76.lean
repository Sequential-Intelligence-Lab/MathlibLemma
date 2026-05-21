import Mathlib

theorem taylorWithinEval_iteratedDeriv_within
    (f : ℝ → E) (s : Set ℝ) (x₀ x : ℝ) (n k : ℕ) (hkn : k ≤ n) :
    iteratedDerivWithin k (fun y => taylorWithinEval f n s x₀ y) s x =
      taylorWithinEval (iteratedDerivWithin k f s) (n - k) s x₀ x := by
  sorry
