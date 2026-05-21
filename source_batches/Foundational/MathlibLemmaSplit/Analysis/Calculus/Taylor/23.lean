import Mathlib

theorem taylorWithinEval_eq_f_of_order_le
    (f : ℝ → E) {n : ℕ} (s : Set ℝ) (x₀ x : ℝ)
    (h : x = x₀) :
    taylorWithinEval f n s x₀ x = f x₀ := by
  sorry
