import Mathlib

lemma hittingBtwn_subset_le
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ}
    {s t : Set ℝ} (h : s ⊆ t) (c N : ι) :
    hittingBtwn f t c N ≤ hittingBtwn f s c N := by
  sorry
