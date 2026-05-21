import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.map_injective_iff {f : α → β} :
    Function.Injective f ↔ ∀ ⦃l₁ l₂ : List α⦄, l₁.map f = l₂.map f → l₁ = l₂ := by
  sorry
