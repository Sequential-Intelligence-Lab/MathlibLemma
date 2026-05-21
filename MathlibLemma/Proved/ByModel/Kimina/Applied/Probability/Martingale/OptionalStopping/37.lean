import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The following are brainstormed lemma statements that might be useful in Mathlib,
inspired by the optional stopping theorem file and its interactions with other areas.
They are intentionally left with `sorry` proofs.
-/

open MeasureTheory

-- 40. Boundedness of stopped process supremum in probability
theorem Submartingale.prob_sup_stopped_le_prob_sup_final
    {Ω : Type*} {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ι : Type*} [Preorder ι]
    (𝒢 : Filtration ι m0) [IsFiniteMeasure μ]
    (f : ι → Ω → ℝ) (hsub : Submartingale f 𝒢 μ)
    (hnonneg : ∀ n ω, 0 ≤ f n ω)
    (τ : Ω → WithTop ι) (hτ : IsStoppingTime 𝒢 τ) (N : ι)
    (hbdd : ∀ ω, τ ω ≤ (N : WithTop ι))
    (ε : ℝ) (hε : 0 < ε) :
    μ {ω | ∃ k : ι, (k : WithTop ι) ≤ τ ω ∧ f k ω ≥ ε} ≤
      μ {ω | ∃ k : ι, k ≤ N ∧ f k ω ≥ ε} := by
  have h1 : {ω | ∃ k : ι, (k : WithTop ι) ≤ τ ω ∧ f k ω ≥ ε} ⊆ {ω | ∃ k : ι, k ≤ N ∧ f k ω ≥ ε} := by
    intro ω h
    rcases h with ⟨k, hk1, hk2⟩
    have h2 : k ≤ N := by
      have h3 : (k : WithTop ι) ≤ τ ω := hk1
      have h4 : τ ω ≤ (N : WithTop ι) := hbdd ω
      have h5 : (k : WithTop ι) ≤ (N : WithTop ι) := by
        exact h3.trans h4
      have h6 : k ≤ N := by
        try { 
          exact (WithTop.coe_le_coe (α := ι)).mp h5
        }
      exact h6
    refine ⟨k, ?_, hk2⟩
    · exact h2
  apply measure_mono
  exact h1