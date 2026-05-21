import Mathlib

lemma hittingBtwn_of_monotone_time
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {g : ι → ι}
    (hg : Monotone g) (s : Set ℝ) (c N : ι) :
    hittingBtwn (fun i => f (g i)) s c N =
      hittingBtwn f s (g c) (g N) := by
  sorry
