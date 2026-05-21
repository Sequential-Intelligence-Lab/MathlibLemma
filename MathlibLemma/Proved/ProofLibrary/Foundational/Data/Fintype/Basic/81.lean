import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.card_univ_pi {ι : Type*} [Fintype ι]
    (α : ι → Type*) [∀ i, Fintype (α i)]
    [DecidableEq ι] [∀ i, DecidableEq (α i)] :
    (Finset.univ : Finset (∀ i, α i)).card =
      ∏ i, (Finset.univ : Finset (α i)).card := by
  have h1 : (Finset.univ : Finset (∀ i, α i)).card = Fintype.card (∀ i, α i) := by
    rw [Finset.card_univ]
    <;>
    infer_instance
  
  have h2 : Fintype.card (∀ i, α i) = ∏ i, Fintype.card (α i) := by
    rw [Fintype.card_pi]
    <;>
    simp_all [Fintype.card_fin]
    <;>
    aesop
  
  have h3 : ∏ i, Fintype.card (α i) = ∏ i, (Finset.univ : Finset (α i)).card := by
    apply Finset.prod_congr rfl
    intro i _
    rw [Finset.card_univ]
    <;>
    infer_instance
  
  have h4 : (Finset.univ : Finset (∀ i, α i)).card = ∏ i, (Finset.univ : Finset (α i)).card := by
    rw [h1]
    rw [h2]
    rw [h3]
  
  apply h4
