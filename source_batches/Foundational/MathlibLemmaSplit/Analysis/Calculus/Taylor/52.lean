import Mathlib

theorem taylor_tendsto_remainder_norm
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s : Set ℝ}
    (hs : Convex ℝ s) (hx₀ : x₀ ∈ s) (hf : ContDiffOn ℝ n f s) :
    Filter.Tendsto
      (fun x => ‖(x - x₀) ^ n‖⁻¹ * ‖f x - taylorWithinEval f n s x₀ x‖)
      (𝓝[s] x₀) (𝓝 0) := by
  sorry
