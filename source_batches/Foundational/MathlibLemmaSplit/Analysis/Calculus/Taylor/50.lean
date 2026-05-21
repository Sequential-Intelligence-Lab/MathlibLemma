import Mathlib

theorem taylor_isLittleO_remainder
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s : Set ℝ}
    (hs : Convex ℝ s) (hx₀ : x₀ ∈ s) (hf : ContDiffOn ℝ n f s) :
    (fun x => f x - taylorWithinEval f n s x₀ x)
      =o[𝓝[s] x₀] fun x => (x - x₀) ^ n := by
  sorry
