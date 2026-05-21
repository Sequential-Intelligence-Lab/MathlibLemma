import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.avg_le_iff
    [LinearOrderedField β] {s : Finset α} (hs : s.Nonempty) (f g : α → β)
    (h : ∀ x ∈ s, f x ≤ g x) :
    (s.sum f) / s.card ≤ (s.sum g) / s.card := by
  sorry
