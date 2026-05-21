import Mathlib

-- Lemmas related to hitting times, crossing times, and stopping times

lemma hittingBtwn_mono_set_left
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s t : Set ℝ}
    (hst : s ⊆ t) (c N : ι) :
    (hittingBtwn f s c N ≤ hittingBtwn f t c N) := by
  sorry
