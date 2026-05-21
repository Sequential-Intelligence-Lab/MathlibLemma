import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.disjoint_left' {s t : Finset α} :
    Disjoint s t ↔ ∀ ⦃a⦄, a ∈ s → a ∈ t → False := by
  constructor
  · -- Assume Disjoint s t, prove ∀ ⦃a⦄, a ∈ s → a ∈ t → False
    intro h
    intro a ha1 ha2
    have h1 : Disjoint s t := h
    have h2 : a ∈ s ∩ t := by
      simp [ha1, ha2]
    have h3 : (s ∩ t) = ∅ := by 
      rw [Finset.disjoint_iff_inter_eq_empty] at h1
      exact h1
    rw [h3] at h2
    simp at h2
  · -- Assume ∀ ⦃a⦄, a ∈ s → a ∈ t → False, prove Disjoint s t
    intro h
    have h1 : s ∩ t = ∅ := by
      ext a
      simp
      intro h3 h4
      have h5 : a ∈ s := h3
      have h6 : a ∈ t := h4
      specialize h h5 h6
      contradiction
    rw [Finset.disjoint_iff_inter_eq_empty]
    exact h1