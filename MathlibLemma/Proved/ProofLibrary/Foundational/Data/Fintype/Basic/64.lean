import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finite.exists_eq_card_fintype (α : Type*) [Fintype α] :
    ∃ n, Fintype.card α = n := by
  have h_main : ∃ n, Fintype.card α = n := by
    refine' ⟨Fintype.card α, _⟩
    <;> rfl
  
  exact h_main
