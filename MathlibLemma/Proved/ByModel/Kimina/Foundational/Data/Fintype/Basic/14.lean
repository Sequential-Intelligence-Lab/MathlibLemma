import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Finset.univ_fin_product_univ_fin (m n : ℕ) :
    (Finset.univ : Finset (Fin m × Fin n)) =
      (Finset.univ : Finset (Fin m)).product (Finset.univ : Finset (Fin n)) := by 
  ext ⟨x, y⟩
  simp [Finset.mem_univ, Finset.mem_product]