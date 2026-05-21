import Mathlib

lemma Real.deriv_log_comp {f : ℝ → ℝ} (hf : Differentiable ℝ f)
    (h₀ : ∀ x, f x ≠ 0) :
    deriv (fun x => Real.log (f x)) =
      fun x => deriv f x / f x := by
  sorry
