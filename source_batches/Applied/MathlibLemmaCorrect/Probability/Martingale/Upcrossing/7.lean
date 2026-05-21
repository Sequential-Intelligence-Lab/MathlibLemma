import Mathlib

lemma hittingBtwn_antitone_right
    {ι Ω} [Preorder ι] [InfSet ι] {f : ι → Ω → ℝ} {s : Set ℝ} :
    Antitone (fun N : ι => hittingBtwn f s (⊥ : ι) N) := by
  sorry
