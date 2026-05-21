import Mathlib

theorem taylor_isLittleO_of_subset
    {f : ℝ → E} {x₀ : ℝ} {n : ℕ} {s t : Set ℝ}
    (hst : s ⊆ t) (hs : Convex ℝ t) (hx₀ : x₀ ∈ s)
    (hf : ContDiffOn ℝ n f t) :
    (fun x => f x - taylorWithinEval f n t x₀ x)
      =o[𝓝[s] x₀] fun x => (x - x₀) ^ n := by
  sorry
