import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fintype.card_pi_fin {n : ℕ} (α : Fin n → Type*)
    [∀ i, Fintype (α i)] :
    Fintype.card (∀ i, α i) = ∏ i, Fintype.card (α i) := by
  have h_main : Fintype.card (∀ i, α i) = ∏ i : Fin n, Fintype.card (α i) := by
    apply Fintype.card_pi
  
  have h_final : Fintype.card (∀ i, α i) = ∏ i, Fintype.card (α i) := by
    simpa using h_main
  
  exact h_final