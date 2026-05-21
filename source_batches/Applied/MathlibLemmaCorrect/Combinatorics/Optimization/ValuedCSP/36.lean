import Mathlib


variable {α β γ δ ι κ D C R S : Type*}
variable [DecidableEq α] [DecidableEq β]

/-! ### Order / lattice related lemmas -/
lemma Finset.card_biUnion (s : Finset α) (t : α → Finset β)
    (h : ∀ a₁ ∈ s, ∀ a₂ ∈ s, a₁ ≠ a₂ → Disjoint (t a₁) (t a₂)) :
    (s.biUnion t).card = s.sum (fun a => (t a).card) := by
  sorry
