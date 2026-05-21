import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.avg_eq_iff
    [LinearOrderedField β] {s : Finset α} (hs : s.Nonempty) (f g : α → β)
    (hle : ∀ x ∈ s, f x ≤ g x)
    (heq : (s.sum f) / s.card = (s.sum g) / s.card) :
    ∀ x ∈ s, f x = g x := by
  sorry

/-! ### Set lemmas -/
