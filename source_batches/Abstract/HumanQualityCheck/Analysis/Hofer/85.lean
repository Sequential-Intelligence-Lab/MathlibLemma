import Mathlib

/-- If `f : ℝ → ℝ` is differentiable and its derivative is bounded, then `f` is Lipschitz. -/
lemma Lipschitz_of_deriv_bounded'
    {f : ℝ → ℝ}
    (hf : Differentiable ℝ f)
    (hderiv : ∀ x, |deriv f x| ≤ 1) :
    LipschitzWith 1 f := by
  -- Mean value theorem: a uniform bound on the derivative gives a Lipschitz bound.
  refine (lipschitzWith_of_nnnorm_deriv_le (𝕜 := ℝ) (f := f) (C := (1 : NNReal)) hf) ?_
  intro x
  -- Convert the bound on `|deriv f x|` to a bound on `‖deriv f x‖₊`.
  have hx : (‖deriv f x‖₊ : ℝ) ≤ (1 : ℝ) := by
    simpa [Real.norm_eq_abs] using hderiv x
  exact_mod_cast hx
