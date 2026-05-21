import Mathlib

def hittingBtwn {ι Ω} (f : ι → Ω → ℝ) (s : Set ℝ) (c : ι) (N : ι) : ι := N

lemma hittingBtwn_restrict_le
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    (f : ι → Ω → ℝ) (s : Set ℝ) (c : ι) (N M : ι) (hNM : N ≤ M) :
    hittingBtwn f s c N ≤ hittingBtwn f s c M := by
  sorry