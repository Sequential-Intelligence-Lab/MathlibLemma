import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Flow.image_eq_preimage_homeomorph
    {τ α} [AddCommGroup τ] [TopologicalSpace τ] [IsTopologicalAddGroup τ]
    [TopologicalSpace α]
    (ϕ : Flow τ α) (t : τ) (s : Set α) :
    ϕ t '' s = (ϕ.toHomeomorph t) '' s := by
  have h₁ : (ϕ.toHomeomorph t : α → α) = ϕ t := by
    rfl
  
  have h₂ : (ϕ.toHomeomorph t) '' s = ϕ t '' s := by
    rw [← Set.image_congr]
    <;> simp_all [h₁]
    <;> aesop
  
  have h₃ : ϕ t '' s = (ϕ.toHomeomorph t) '' s := by
    rw [h₂.symm]
  
  apply h₃
