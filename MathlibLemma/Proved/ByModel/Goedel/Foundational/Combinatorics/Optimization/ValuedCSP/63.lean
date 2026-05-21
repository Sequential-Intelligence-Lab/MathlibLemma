import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.forall_iff_univ {n} (p : Fin n → Prop) :
    (∀ i, p i) ↔ ∀ i ∈ (Finset.univ : Finset (Fin n)), p i := by
  have h_main : (∀ i, p i) ↔ ∀ i ∈ (Finset.univ : Finset (Fin n)), p i := by
    constructor
    · -- Prove the forward direction: (∀ i, p i) → (∀ i ∈ Finset.univ, p i)
      intro h
      intro i _
      exact h i
    · -- Prove the backward direction: (∀ i ∈ Finset.univ, p i) → (∀ i, p i)
      intro h
      intro i
      have hi : i ∈ (Finset.univ : Finset (Fin n)) := Finset.mem_univ i
      exact h i hi
  exact h_main