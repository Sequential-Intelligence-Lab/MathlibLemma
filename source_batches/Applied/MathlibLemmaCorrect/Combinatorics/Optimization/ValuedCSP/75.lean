import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Set.injOn_of_injective (f : α → β) (s : Set α)
    (h : Function.Injective f) : Set.InjOn f s := by
  sorry
