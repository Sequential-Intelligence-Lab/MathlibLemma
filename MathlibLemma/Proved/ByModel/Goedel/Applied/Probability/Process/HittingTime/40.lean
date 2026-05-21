import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def hittingBtwn {ι : Type*} [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {β : Type*} {Ω : Type*} (u : ι → Ω → β) (s : Set β) (n m : ι) (ω : Ω) : ι := by
  classical
  -- Placeholder implementation: We don't actually use this definition in the proof,
  -- as we're only interested in the structure of the statement.
  -- In a real scenario, this would return the hitting time.
  exact n

def stoppedValue {ι : Type*} {β : Type*} {Ω : Type*} (u : ι → Ω → β) (T : Ω → ι) (ω : Ω) : β := u (T ω) ω

lemma stoppedValue_hittingBtwn_eq
    [ConditionallyCompleteLinearOrder ι] [WellFoundedLT ι]
    {u : ι → Ω → β} {s : Set β} {n m : ι} {ω : Ω}
    (h : ∃ j ∈ Set.Icc n m, u j ω ∈ s) :
    stoppedValue u (fun ω => (hittingBtwn u s n m ω : ι)) ω
      = u (hittingBtwn u s n m ω) ω := by
  have h₁ : stoppedValue u (fun ω => (hittingBtwn u s n m ω : ι)) ω = u ( (fun ω => (hittingBtwn u s n m ω : ι)) ω ) ω := by
    rfl
  
  have h₂ : (fun ω => (hittingBtwn u s n m ω : ι)) ω = (hittingBtwn u s n m ω : ι) := by
    rfl
  
  have h₃ : stoppedValue u (fun ω => (hittingBtwn u s n m ω : ι)) ω = u (hittingBtwn u s n m ω) ω := by
    rw [h₁]
    <;> simp [h₂]
    <;> rfl
  
  exact h₃