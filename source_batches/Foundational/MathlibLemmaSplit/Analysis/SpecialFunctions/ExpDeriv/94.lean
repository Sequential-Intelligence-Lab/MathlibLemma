import Mathlib

theorem Real.iteratedDeriv_exp_comp (n : ℕ) {f : ℝ → ℝ}
    (hf : ContDiff ℝ ⊤ f) :
    iteratedDeriv n (fun x => Real.exp (f x)) =
      fun x => (iteratedDeriv n f x) * Real.exp (f x) := by
  sorry
