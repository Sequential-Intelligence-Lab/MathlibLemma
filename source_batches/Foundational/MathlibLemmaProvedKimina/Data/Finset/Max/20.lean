import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.max'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, x ≤ a ↔ x ≤ b) :
    a = b := by
  have h1 : a ≤ b := by
    have h2 := h a ha
    have h3 : a ≤ a := by
      exact le_rfl
    have h4 : a ≤ b := by 
      tauto
    exact h4
  have h2 : b ≤ a := by
    have h3 := h b hb
    have h4 : b ≤ b := by
      exact le_rfl
    have h5 : b ≤ a := by 
      tauto
    exact h5
  have h3 : a = b := by
    exact le_antisymm h1 h2
  exact h3