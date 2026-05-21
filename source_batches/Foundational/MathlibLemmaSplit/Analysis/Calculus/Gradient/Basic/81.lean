import Mathlib

theorem gradient_lipschitz_of_fderiv_bdd
    {K : ℝ} (hK : 0 ≤ K)
    (h : ∀ x, ‖fderiv 𝕜 f x‖ ≤ K) :
    LipschitzWith K (fun x => ∇ f x) := by
  sorry
