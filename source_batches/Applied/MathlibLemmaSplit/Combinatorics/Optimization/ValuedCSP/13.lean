import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma top_gt_iff_ne_top [Preorder α] [OrderTop α] {a : α} : a < ⊤ ↔ a ≠ ⊤ := by
  sorry
