import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.min'_insert_of_ge {α} [LinearOrder α] {a : α} {s : Finset α}
    (hs : s.Nonempty) (h : ∀ x ∈ s, a ≤ x) :
    (insert a s).min' (s.insert_nonempty a) = a := by
  have h1 : a ∈ insert a s := by simp
  have h2 : ∀ x ∈ insert a s, a ≤ x := by
    intro x hx
    simp at hx ⊢
    rcases hx with (rfl | hx)
    · -- Case x = a
      all_goals
        try { simp }
    · -- Case x ∈ s
      have hx2 : x ∈ s := by assumption
      have hx3 : a ≤ x := h x hx2
      exact hx3
  have h5 : (insert a s).min' (s.insert_nonempty a) = a := by
    have h6 : (insert a s).min' (s.insert_nonempty a) = a ↔ a ∈ insert a s ∧ ∀ b ∈ insert a s, a ≤ b := by
      apply Finset.min'_eq_iff
    rw [h6]
    constructor
    · exact h1
    · intro b hb
      apply h2 b hb
  exact h5