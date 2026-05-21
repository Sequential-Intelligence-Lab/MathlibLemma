import Mathlib

lemma hittingBtwn_strictMono_left
    {ι Ω} [ConditionallyCompleteLinearOrderBot ι]
    {f : ι → Ω → ℝ} {s : Set ℝ} (ω : Ω) :
    StrictMono fun c => hittingBtwn f s c (⊤ : ι) ω := by
  sorry
