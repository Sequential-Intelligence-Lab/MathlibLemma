import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_fun_fin {n : ℕ} (β : Type*) [Fintype β] :
    Fintype.card (Fin n → β) = (Fintype.card β)^n := by
  have h_main : Fintype.card (Fin n → β) = (Fintype.card β)^n := by
    rw [Fintype.card_pi]
    <;> simp [Fintype.card_fin]
    <;> rfl
  exact h_main