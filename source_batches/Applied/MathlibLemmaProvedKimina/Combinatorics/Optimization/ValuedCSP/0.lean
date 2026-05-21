import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma le_of_lt_of_le' [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b ≤ c) : a ≤ c := by
  have h3 : a ≤ b := h₁.le
  exact h3.trans h₂