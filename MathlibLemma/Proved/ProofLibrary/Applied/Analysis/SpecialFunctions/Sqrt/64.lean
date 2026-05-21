import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma isClosed_range_sqrt :
    IsClosed (Set.range Real.sqrt) := by 
  have h1 : Set.range Real.sqrt = Set.Ici 0 := by
    ext y
    simp only [Set.mem_range, Set.mem_setOf_eq, Set.mem_Ici]
    constructor
    · -- Assume y ∈ range sqrt, need to show y ≥ 0
      rintro ⟨x, hx⟩
      have h2 : 0 ≤ Real.sqrt x := Real.sqrt_nonneg x
      linarith [hx, h2]
    · -- Assume y ≥ 0, need to show y ∈ range sqrt
      intro hy
      use y ^ 2
      rw [Real.sqrt_sq (show 0 ≤ y by linarith)]
  rw [h1]
  apply isClosed_Ici
