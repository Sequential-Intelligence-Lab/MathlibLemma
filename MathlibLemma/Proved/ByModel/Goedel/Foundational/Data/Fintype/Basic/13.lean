import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_fin (n : ℕ) :
    (Finset.univ : Finset (Fin n)).card = n := by
  have h₁ : (Finset.univ : Finset (Fin n)).card = Fintype.card (Fin n) := by
    rw [Finset.card_univ]
    <;> simp [Fintype.card_fin]
  
  have h₂ : Fintype.card (Fin n) = n := by
    simp [Fintype.card_fin]
  
  have h₃ : (Finset.univ : Finset (Fin n)).card = n := by
    rw [h₁, h₂]
  
  apply h₃