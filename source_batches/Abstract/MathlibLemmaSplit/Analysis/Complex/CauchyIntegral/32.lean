import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Complex.deriv_conj_mul_eq_zero_of_holomorphic {f : ℂ → ℂ} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) :
    ∀ᵐ z in Measure.restrict Measure.volume s,
      deriv (fun z => Complex.conj (f z) * z) z = Complex.conj (deriv f z) * z :=
by
  sorry

/-! #### Relationships between various notions of analyticity and differentiability -/
