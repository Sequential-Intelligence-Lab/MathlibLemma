import Mathlib

/-- If `f : ℝ → ℝ` is continuous and integrable on every compact interval and
`∫_0^R f` has a limit as `R → ∞`, then the improper integral from 0 to ∞ exists. -/
lemma exists_improper_integral_atTop_of_tendsto_integral
    {f : ℝ → ℝ}
    (hf : ∀ a b, a ≤ b → IntegrableOn f (Set.Icc a b))
    (hlim : ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L)) :
    ∃ L, Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, f x) atTop (𝓝 L) := by
  sorry
