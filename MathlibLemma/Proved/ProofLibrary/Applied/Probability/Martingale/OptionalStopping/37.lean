import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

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
  apply μ.mono
  intro ω hω
  obtain ⟨k, hkτ, hkε⟩ := hω
  use k
  constructor
  . apply WithTop.coe_le_coe.1
    exact le_trans hkτ (hbdd ω)
  . exact hkε
