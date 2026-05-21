import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma support_comp_subset {α β γ} [Zero γ] (f : β → γ) (g : α → β) :
    Function.support (fun x => f (g x)) ⊆ g ⁻¹' Function.support f := by
  have h_main : ∀ (x : α), x ∈ Function.support (fun x => f (g x)) → x ∈ g ⁻¹' Function.support f := by
    intro x hx
    have h1 : f (g x) ≠ 0 := by
      -- Extract the condition from the support membership
      simpa [Function.support] using hx
    have h2 : g x ∈ Function.support f := by
      -- Show that g x is in the support of f
      simp [Function.support] at h1 ⊢
      <;> exact h1
    -- Conclude that x is in the preimage of the support of f under g
    exact h2
  
  have h_final : Function.support (fun x => f (g x)) ⊆ g ⁻¹' Function.support f := by
    intro x hx
    exact h_main x hx
  
  exact h_final
