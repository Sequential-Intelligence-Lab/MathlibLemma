import Mathlib

lemma hittingBtwn_eq_right_of_none_mem
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    (h : ∀ i ω, f i ω ∉ s) (c N : ι) :
    hittingBtwn f s c N = N := by
  sorry
