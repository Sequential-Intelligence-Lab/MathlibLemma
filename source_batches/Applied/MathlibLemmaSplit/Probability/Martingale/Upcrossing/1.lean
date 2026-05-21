import Mathlib

lemma hittingBtwn_mono_right
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ}
    {c₁ c₂ N : ι} (hc : c₁ ≤ c₂) :
    hittingBtwn f s c₂ N ≤ hittingBtwn f s c₁ N := by
  sorry
