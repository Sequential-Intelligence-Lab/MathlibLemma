import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.Perm.length_eq {l₁ l₂ : List α} (h : l₁ ~ l₂) :
    l₁.length = l₂.length := by
  sorry
