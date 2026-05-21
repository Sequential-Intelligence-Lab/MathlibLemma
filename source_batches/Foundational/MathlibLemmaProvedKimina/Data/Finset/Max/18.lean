import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.max'_eq_of_mem {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s) (hle : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    s.max' hs = a ↔ s.max' hs = b := by 
  have h1 : a ≤ b := by
    have h2 := hle a ha
    have h3 : a ≤ a := by
      exact le_rfl
    tauto
  have h2 : b ≤ a := by
    have h3 := hle b hb
    have h4 : b ≤ b := by
      exact le_rfl
    tauto
  have h3 : a = b := by
    exact le_antisymm h1 h2
  rw [show b = a by exact h3.symm]
  all_goals
    exact Iff.rfl