import Mathlib

theorem iteratedDerivWithin_taylorWithinEval_succ_zero
    (f : ℝ → E) (s : Set ℝ) (x₀ : ℝ) (n : ℕ) :
    iteratedDerivWithin (n + 1) (fun x => taylorWithinEval f n s x₀ x) s x₀ = 0 := by
  sorry
