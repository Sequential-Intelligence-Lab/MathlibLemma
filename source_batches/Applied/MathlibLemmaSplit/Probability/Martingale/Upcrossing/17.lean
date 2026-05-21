import Mathlib

lemma hittingBtwn_eventually_const
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι}
    (h : ∀ᶠ i in Filter.atTop, ∀ ω, f i ω ∈ s) :
    ∀ᵐ ω, ∃ i, hittingBtwn f s c N ω = i := by
  sorry
