import Mathlib

theorem taylorWithinEval_eventually_eq_f
    {f : ℝ → E} {s : Set ℝ} {x₀ : ℝ} {n : ℕ}
    (hf : ContDiffOn ℝ n f s) (hs : IsOpen s) :
    ∀ᶠ x in 𝓝[s] x₀,
      taylorWithinEval f n s x₀ x = f x := by
  sorry
