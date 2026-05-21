import Mathlib

lemma hittingBtwn_mem_iff
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} {c N : ι} (ω : Ω) :
    (∃ i, c ≤ i ∧ i ≤ N ∧ f i ω ∈ s) ↔
      hittingBtwn f s c N ω < N := by
  sorry
