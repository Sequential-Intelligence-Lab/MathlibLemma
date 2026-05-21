import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.Perm.filter {l₁ l₂ : List α} (p : α → Bool)
    (h : l₁ ~ l₂) : l₁.filter p ~ l₂.filter p := by
  sorry
