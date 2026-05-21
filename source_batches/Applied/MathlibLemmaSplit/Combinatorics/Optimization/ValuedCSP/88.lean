import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma FractionalOperation.size_pos_of_valid {ω : FractionalOperation D m}
    (h : ω.IsValid) : 0 < ω.size := by
  sorry
