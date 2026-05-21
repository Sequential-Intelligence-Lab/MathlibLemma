import Mathlib

lemma hittingBtwn_eq_right_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    hittingBtwn f s c N ω = N ↔
      ∀ i, c ≤ i → i ≤ N → f i ω ∉ s := by
  sorry
