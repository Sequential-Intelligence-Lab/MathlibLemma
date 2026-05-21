import Mathlib

lemma hittingBtwn_mono_process
    {ι Ω} [Preorder ι] [InfSet ι]
    {f g : ι → Ω → ℝ} {s : Set ℝ}
    (hfg : ∀ i ω, f i ω ≤ g i ω)
    (hs : IsClosed s)
    (c N : ι) :
    hittingBtwn g s c N ≤ hittingBtwn f s c N := by
  sorry
