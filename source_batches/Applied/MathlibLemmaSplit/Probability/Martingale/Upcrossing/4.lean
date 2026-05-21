import Mathlib

lemma hittingBtwn_eq_left_of_all_mem
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    (h : ∀ i ω, f i ω ∈ s) (c N : ι) :
    hittingBtwn f s c N = c := by
  sorry
