import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.min'_eq_of_forall_le_iff {α} [LinearOrder α] {s : Finset α} (hs : s.Nonempty)
    {a b : α} (ha : a ∈ s) (hb : b ∈ s)
    (h : ∀ x ∈ s, a ≤ x ↔ b ≤ x) :
    a = b := by
  have h1 := h a ha
  have h2 := h b hb
  have h3 : b ≤ a := by
    have h4 : a ≤ a := by
      exact le_rfl
    have h6 : a ≤ a ↔ b ≤ a := h1
    tauto
  have h7 : a ≤ b := by
    have h8 : b ≤ b := by
      exact le_rfl
    have h10 : a ≤ b ↔ b ≤ b := h2
    tauto
  have h11 : a = b := by
    apply le_antisymm
    · exact h7
    · exact h3
  exact h11