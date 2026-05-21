import Mathlib

/-- If `f : ℝ → ℝ` is continuous, nonnegative, and integrable on every bounded interval,
then the improper integral from `0` to `+∞` exists as a limit of integrals. (Schematic.) -/
lemma exists_lim_integral_atTop_of_nonneg
    (f : ℝ → ℝ)
    (hf_cont : Continuous f)
    (hf_nonneg : ∀ x, 0 ≤ f x)
    (hf_int : ∀ a b, a ≤ b → IntegrableOn f (Set.Icc a b)) :
    ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L) := by
  sorry
