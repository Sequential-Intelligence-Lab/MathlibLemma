import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_inter
    [Monoid M] [MulAction M α] (s t : Set α)
    (hs : s ⊆ MulAction.fixedPoints M α)
    (ht : t ⊆ MulAction.fixedPoints M α) :
    s ∩ t ⊆ MulAction.fixedPoints M α := by
  intro x hx
  have h1 : x ∈ s := hx.1
  have h2 : x ∈ t := hx.2
  have h6 : ∀ m : M, m • x = x := by
    have h7 : x ∈ s := h1
    have h9 : x ∈ MulAction.fixedPoints M α := by
      apply hs
      exact h7
    have h10 : ∀ m : M, m • x = x := by
      simpa using h9
    simpa using h10
  have h8 : x ∈ MulAction.fixedPoints M α := by
    have h6' : ∀ m : M, m • x = x := h6
    simpa using h6'
  exact h8