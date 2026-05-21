import Mathlib

theorem taylorCoeffWithin_comp
    (f : ℝ → ℝ) (g : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ)
    (hf : ContDiffOn ℝ k f s)
    (hg : ContDiffOn ℝ k g (f '' s)) :
    taylorCoeffWithin (fun x => g (f x)) k s x₀ =
      ∑ p in Finset.antidiagonal k,
        ?m_1 := by
  sorry
