import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma support_subset_iff {α β} [Zero β] (f g : α → β) :
    (Function.support f ⊆ Function.support g) ↔
      ∀ x, g x = 0 → f x = 0 := by
  constructor
  · -- Forward direction: if support f ⊆ support g, then ∀ x, g x = 0 → f x = 0
    intro h
    intro x hg
    have h2 : x ∉ Function.support g := by
      simp [hg]
    have h3 : x ∉ Function.support f := by
      intro h4
      have h4' : x ∈ Function.support g := h h4
      have h5 : x ∉ Function.support g := h2
      contradiction
    have hf0 : f x = 0 := by
      simp at h3 ⊢
      all_goals try tauto
    tauto
  · -- Backward direction: if ∀ x, g x = 0 → f x = 0, then support f ⊆ support g
    intro h
    intro x hx
    have hfne : f x ≠ 0 := by
      have h1 : x ∈ Function.support f := hx
      simp at h1 ⊢
      all_goals try tauto
    have h2 : g x ≠ 0 := by
      by_contra hgeq
      have hf0 : f x = 0 := h x (show g x = 0 by tauto)
      contradiction
    have h3 : x ∈ Function.support g := by
      simp at h2 ⊢
      all_goals try tauto
    exact h3