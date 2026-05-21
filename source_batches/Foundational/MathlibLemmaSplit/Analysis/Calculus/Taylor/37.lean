import Mathlib

theorem Real.taylor_tendsto_at'
    {f : ℝ → ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    Filter.Tendsto
      (fun x => (f x - taylorWithinEval f n univ x₀ x) / (x - x₀) ^ n)
      (𝓝 x₀) (𝓝 0) := by
  sorry
