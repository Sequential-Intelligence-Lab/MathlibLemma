import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma stoppedProcess_smul
  {Ω ι β : Type*} [LinearOrder ι] [Nonempty ι]
  [SMul ℝ β]
  (c : ℝ) (u : ι → Ω → β) (τ : Ω → WithTop ι) :
  MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ
    =
  fun i ω => c • MeasureTheory.stoppedProcess u τ i ω := by
  have h_main : ∀ (i : ι) (ω : Ω), (MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ) i ω = c • (MeasureTheory.stoppedProcess u τ i ω) := by
    intro i ω
    dsimp [MeasureTheory.stoppedProcess]
    -- Simplify the left side: (MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ) i ω
    -- This becomes: if i ≤ τ ω then c • u i ω else c • u i ω = c • u i ω
    -- Simplify the right side: c • (MeasureTheory.stoppedProcess u τ i ω)
    -- This becomes: c • (if i ≤ τ ω then u i ω else u i ω) = c • u i ω
    -- Both sides are equal to c • u i ω
    <;> split_ifs <;> simp_all [smul_smul]
    <;>
    (try {
      norm_num
      <;>
      simp_all [smul_smul]
    })
    <;>
    (try {
      ring_nf
      <;>
      simp_all [smul_smul]
    })
  
  funext i ω
  have h₁ : (MeasureTheory.stoppedProcess (fun i ω => c • u i ω) τ) i ω = c • (MeasureTheory.stoppedProcess u τ i ω) := h_main i ω
  exact h₁