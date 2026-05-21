import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma nsmul_injective [AddLeftCancelMonoid α] (n : ℕ) (hn : n ≠ 0) :
    Function.Injective (fun x : α => n • x) := by
  sorry
