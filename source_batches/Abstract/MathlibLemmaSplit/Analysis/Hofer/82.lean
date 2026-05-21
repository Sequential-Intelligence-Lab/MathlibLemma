import Mathlib

/-- If `f : ℝ → ℝ` is continuous and integrable on any bounded interval, and tends to 0 at
infinity, then the improper integral from `0` to `∞` of `f'` equals `-f 0`. (Schematic.) -/
lemma integral_deriv_atTop_of_tendsto_zero
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (h0 : IntegrableOn (deriv f) (Set.Icc 0 1))
    (hdec : ∀ a b, a ≤ b → IntegrableOn (deriv f) (Set.Icc a b))
    (hlim : Tendsto f atTop (𝓝 0)) :
    Tendsto (fun R => ∫ x in Set.Icc (0 : ℝ) R, deriv f x) atTop (𝓝 (-f 0)) := by
  sorry
