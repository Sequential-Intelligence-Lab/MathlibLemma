import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma Set.Countable.preimage_analytic_isClosedSet
    {f : ℂ → ℂ} (hf : AnalyticOn ℂ f Set.univ)
    (s : Set ℂ) (hs : IsClosed s) (hs' : s ≠ Set.univ) :
    (f ⁻¹' s).Countable :=
by
  sorry
