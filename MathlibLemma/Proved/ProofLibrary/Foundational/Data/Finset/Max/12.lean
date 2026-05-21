import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.max'_filter_lt {α : Type _} [LinearOrder α] (s : Finset α) (a : α)
    (hs : (s.filter fun x ↦ x < a).Nonempty) :
    (s.filter fun x ↦ x < a).max' hs < a := by
  have h1 : ∀ x ∈ s.filter (fun x ↦ x < a), x < a := by
    intro x hx
    simp at hx ⊢
    all_goals tauto
  have h2 : (s.filter (fun x ↦ x < a)).max' hs ∈ s.filter (fun x ↦ x < a) := by
    apply Finset.max'_mem
  have h3 : (s.filter (fun x ↦ x < a)).max' hs < a := by
    specialize h1 ((s.filter (fun x ↦ x < a)).max' hs) h2
    simpa using h1
  exact h3
