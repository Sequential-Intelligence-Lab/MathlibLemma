import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.ofFn_comp (f : Fin n → α) (g : α → β) :
    List.ofFn (fun i : Fin n => g (f i)) = (List.ofFn f).map g := by
  sorry
