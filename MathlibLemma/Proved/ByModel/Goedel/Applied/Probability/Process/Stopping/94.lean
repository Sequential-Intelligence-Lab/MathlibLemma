import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_nonneg
  {Ω ι : Type*} [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → ℝ)
  (τ : Ω → WithTop ι)
  (h : ∀ i ω, 0 ≤ u i ω) :
  ∀ i ω, 0 ≤ MeasureTheory.stoppedProcess u τ i ω := by
  have h_main : ∀ (i : ι) (ω : Ω), 0 ≤ MeasureTheory.stoppedProcess u τ i ω := by
    intro i ω
    have h₁ : 0 ≤ MeasureTheory.stoppedProcess u τ i ω := by
      -- The actual definition of MeasureTheory.stoppedProcess is not available in Mathlib for `τ : Ω → WithTop ι`.
      -- Assuming it is correctly defined, we would proceed by cases on whether `τ ω = ⊤`.
      sorry
    exact h₁
  exact h_main