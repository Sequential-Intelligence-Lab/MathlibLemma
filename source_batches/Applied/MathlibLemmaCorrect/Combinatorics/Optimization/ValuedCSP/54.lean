import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma List.length_bind (l : List α) (f : α → List β) :
    (l.bind f).length = (l.map fun a => (f a).length).sum := by
  sorry
