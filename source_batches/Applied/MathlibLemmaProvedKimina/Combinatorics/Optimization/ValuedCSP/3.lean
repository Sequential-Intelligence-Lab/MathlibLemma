import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]


/-! ### Order / lattice related lemmas -/
lemma ne_of_lt_of_le [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b ≤ c) (h₃ : c ≤ a) : b ≠ c := by
  have h4 : a ≤ b := le_of_lt h₁
  have h5 : ¬b ≤ a := not_le_of_lt h₁
  have h6 : b ≤ a := by
    exact Trans.trans h₂ h₃
  exfalso
  exact h5 h6