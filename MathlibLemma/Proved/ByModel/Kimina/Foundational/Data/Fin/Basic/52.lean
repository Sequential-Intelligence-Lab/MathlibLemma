import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Fin.isLeast_zero {n : ℕ} [NeZero n] : IsLeast (Set.univ : Set (Fin n)) 0 := by 
  constructor
  · -- Show that 0 is in the universal set
    simp
  · -- Show that 0 is less than or equal to any element in the universal set
    intro b hb
    simp at hb ⊢
    all_goals try { 
      try { 
        apply Fin.zero_le
      }
    }