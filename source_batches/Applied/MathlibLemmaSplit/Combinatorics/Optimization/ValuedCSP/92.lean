import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.Perm.of_ofFn_perm {n : ℕ} {x y : Fin n → D}
    (h : List.ofFn x ~ List.ofFn y) :
    List.Perm (List.ofFn x) (List.ofFn y) := by
  exact h
