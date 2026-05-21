import Mathlib

/-- A holomorphic function on an annulus with constant modulus on each boundary component is of
the form `c z^n` for some integer `n` and complex `c`. -/
lemma eqOn_monomial_of_modulus_constant_on_boundaries
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (hBoundInner : ∃ M₁ : ℝ, ∀ z ∈ Metric.sphere c r, ‖f z‖ = M₁)
    (hBoundOuter : ∃ M₂ : ℝ, ∀ z ∈ Metric.sphere c R, ‖f z‖ = M₂) :
    ∃ (n : ℤ) (a : ℂ), Set.EqOn f (fun z => a * (z - c) ^ n) (Metric.annulus c r R) := by
  sorry
