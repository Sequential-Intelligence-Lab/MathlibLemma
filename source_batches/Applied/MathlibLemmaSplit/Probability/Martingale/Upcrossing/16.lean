import Mathlib

lemma hittingBtwn_strict_mono_process_Ioi
    {ι Ω} [Preorder ι] [InfSet ι]
    {f : ι → Ω → ℝ} (hf : ∀ i ω, StrictMono fun t : ℝ => f i ω + t)
    (c N : ι) (a : ℝ) :
    hittingBtwn f (Set.Ioi a) c N =
      hittingBtwn f (Set.Ici a) c N := by
  sorry
