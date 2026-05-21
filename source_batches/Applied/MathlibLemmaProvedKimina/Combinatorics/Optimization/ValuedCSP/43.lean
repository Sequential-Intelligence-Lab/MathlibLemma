import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.disjoint_right' {s t : Finset α} :
    Disjoint s t ↔ ∀ ⦃a⦄, a ∈ t → a ∈ s → False := by
  constructor
  · -- Forward direction: If s and t are disjoint, then ∀ a, a ∈ t → a ∈ s → False
    intro h
    intro a ht hs
    have h1 : Disjoint s t := h
    have h2 : a ∈ s := by simpa using hs
    have h3 : a ∈ t := by simpa using ht
    have h6 : ∀ x ∈ s, x ∉ t := by
      rw [Finset.disjoint_left] at h1
      exact h1
    specialize h6 a h2
    tauto
  · -- Backward direction: If ∀ a, a ∈ t → a ∈ s → False, then s and t are disjoint
    intro h
    apply Finset.disjoint_left.mpr
    intro x hx
    by_contra h8
    have h9 : x ∈ t := h8
    have h10 : x ∈ s := hx
    have h11 : False := h (show x ∈ t by exact h9) (show x ∈ s by exact h10)
    contradiction