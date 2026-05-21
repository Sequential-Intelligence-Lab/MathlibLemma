import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Multiset.card_bind (s : Multiset α) (t : α → Multiset β) :
    (s.bind t).card = (s.map fun a => (t a).card).sum := by
  sorry
