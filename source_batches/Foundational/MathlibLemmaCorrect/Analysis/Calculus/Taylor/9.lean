import Mathlib

theorem taylorWithin_const (c : E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun _ => c) n s x₀ = PolynomialModule.single ℝ 0 c := by
  sorry
