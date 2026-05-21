import Mathlib

theorem taylorWithin_smul (c : ℝ) (f : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorWithin (fun x => c • f x) n s x₀ =
      PolynomialModule.mapRange (fun e => c • e) (taylorWithin f n s x₀) := by
  sorry
