import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.deriv_mul_conj_eq_zero_of_holomorphic {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    ∀ᵐ z in Measure.restrict Measure.volume s,
      deriv (fun z => f z * Complex.conj z) z = 0 :=
by
  sorry
