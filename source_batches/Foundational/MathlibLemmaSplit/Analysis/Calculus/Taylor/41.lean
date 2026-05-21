import Mathlib

theorem taylor_tendsto_univ
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiff ℝ n f) :
    Filter.Tendsto
      (fun x => ((x - x₀) ^ n)⁻¹ • (f x - taylorWithinEval f n univ x₀ x))
      (𝓝 x₀) (𝓝 0) := by
  sorry
