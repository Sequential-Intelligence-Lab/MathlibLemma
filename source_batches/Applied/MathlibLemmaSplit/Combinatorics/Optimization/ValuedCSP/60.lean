import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.ofFn_const (a : α) (n : ℕ) :
    List.ofFn (fun _ : Fin n => a) = List.replicate n a := by
  sorry

/-! ### Fin / VecNotation / matrix style lemmas -/
