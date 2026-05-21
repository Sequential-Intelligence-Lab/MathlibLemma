import Mathlib


/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/
lemma AnalyticOn.eq_of_eqOn_hasLimitPoint
    {f g : ℂ → E} {s : Set ℂ}
    (hf : AnalyticOn ℂ f s) (hg : AnalyticOn ℂ g s)
    {z₀ : ℂ} (hz₀ : z₀ ∈ s) (hacc : z₀ ∈ closure s)
    (hfg : ∀ᵐ z in Measure.restrict Measure.volume s, f z = g z) :
    f = g :=
by
  sorry
