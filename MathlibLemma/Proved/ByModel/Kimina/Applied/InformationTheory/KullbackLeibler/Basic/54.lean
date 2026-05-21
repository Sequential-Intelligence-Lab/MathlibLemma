import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


namespace InformationTheory

open MeasureTheory

/-- KL divergence is invariant under adding a μ-null measure to ν. -/
lemma klDiv_add_null_right
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    (hμρ : μ ≪ ρ) (hnρ : ρ = 0) :
    klDiv μ (ν + ρ) = klDiv μ ν := by 
  have h1 : ν + ρ = ν := by
    rw [hnρ]
    all_goals simp
  rw [h1]