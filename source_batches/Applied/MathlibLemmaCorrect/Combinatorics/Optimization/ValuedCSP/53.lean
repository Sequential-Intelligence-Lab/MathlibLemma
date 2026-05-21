import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.Perm.comp_right {l₁ l₂ : List α} (h : l₁ ~ l₂) (f : α → β) :
    l₁.map f ~ l₂.map f := by
  sorry
