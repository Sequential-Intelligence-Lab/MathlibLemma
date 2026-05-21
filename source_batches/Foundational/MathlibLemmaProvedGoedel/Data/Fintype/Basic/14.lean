import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.univ_fin_product_univ_fin (m n : ℕ) :
    (Finset.univ : Finset (Fin m × Fin n)) =
      (Finset.univ : Finset (Fin m)).product (Finset.univ : Finset (Fin n)) := by
  have h_main : (Finset.univ : Finset (Fin m × Fin n)) = (Finset.univ : Finset (Fin m)).product (Finset.univ : Finset (Fin n)) := by
    apply Finset.ext
    intro ⟨a, b⟩
    simp [Finset.mem_product]
    <;>
    (try decide) <;>
    (try simp_all [Finset.mem_univ]) <;>
    (try aesop)
  
  apply h_main