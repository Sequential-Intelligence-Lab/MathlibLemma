import Mathlib

theorem Real.taylor_isLittleO_at
    {f : ℝ → ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    (fun x => f x - taylorWithinEval f n univ x₀ x)
      =o[𝓝 x₀] fun x => (x - x₀) ^ n := by
  sorry
