import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_sigma {α : Type*} [Fintype α]
    (β : α → Type*) [∀ a, Fintype (β a)] :
    (Finset.univ : Finset (Sigma β)).card =
      ∑ a, (Finset.univ : Finset (β a)).card := by
  have h1 : (Finset.univ : Finset (Sigma β)).card = Fintype.card (Sigma β) := by
    rw [Finset.card_univ]
    <;> simp [Fintype.card_congr (Equiv.refl (Sigma β))]
  
  have h2 : Fintype.card (Sigma β) = ∑ a : α, Fintype.card (β a) := by
    rw [Fintype.card_sigma]
    <;>
    simp_all [Fintype.card_fin]
    <;>
    aesop
  
  have h3 : ∀ a : α, (Finset.univ : Finset (β a)).card = Fintype.card (β a) := by
    intro a
    rw [Finset.card_univ]
    <;> simp [Fintype.card_congr (Equiv.refl (β a))]
  
  have h4 : ∑ a : α, (Finset.univ : Finset (β a)).card = ∑ a : α, Fintype.card (β a) := by
    apply Finset.sum_congr rfl
    intro a _
    rw [h3 a]
  
  have h5 : (Finset.univ : Finset (Sigma β)).card = ∑ a : α, (Finset.univ : Finset (β a)).card := by
    calc
      (Finset.univ : Finset (Sigma β)).card = Fintype.card (Sigma β) := h1
      _ = ∑ a : α, Fintype.card (β a) := h2
      _ = ∑ a : α, (Finset.univ : Finset (β a)).card := by rw [h4]
  
  simpa using h5
