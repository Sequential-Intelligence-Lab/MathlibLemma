import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.min'_filter_gt {α} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ a < x).Nonempty) :
    a < (s.filter (fun x ↦ a < x)).min' hs := by
  have h1 : ∀ x ∈ s.filter (fun x ↦ a < x), a < x := by
    intro x hx
    have h2 : x ∈ s ∧ a < x := by
      simp at hx ⊢
      tauto
    exact h2.2
  have h4 : (s.filter (fun x ↦ a < x)).min' hs ∈ s.filter (fun x ↦ a < x) := by
    apply Finset.min'_mem
  specialize h1 ((s.filter (fun x ↦ a < x)).min' hs) h4
  simpa using h1