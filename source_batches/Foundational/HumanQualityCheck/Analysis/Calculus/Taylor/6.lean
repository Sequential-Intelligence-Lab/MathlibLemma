import Mathlib

variable {E : Type _} [NormedAddCommGroup E] [NormedSpace ℝ E]

/--
Requires `ContDiffOn ℝ k f s` and `ContDiffOn ℝ k g s`.
Otherwise, linearity may fail due to the "junk value" (zero) definition
for non-differentiable functions (e.g., if `f` is smooth but `g` is not).
-/
theorem taylorCoeffWithin_sub (f g : ℝ → E) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => f x - g x) k s x₀ =
      taylorCoeffWithin f k s x₀ - taylorCoeffWithin g k s x₀ := by
    sorry
