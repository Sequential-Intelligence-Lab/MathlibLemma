import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.card_sigma {s : Finset α} (t : α → Finset β) :
    (s.sigma t).card = s.sum (fun a => (t a).card) := by
  sorry
