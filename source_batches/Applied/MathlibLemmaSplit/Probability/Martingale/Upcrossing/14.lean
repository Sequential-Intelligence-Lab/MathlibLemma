import Mathlib

lemma hittingBtwn_eq_left_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    hittingBtwn f s c N ω = c ↔ f c ω ∈ s := by
  sorry
