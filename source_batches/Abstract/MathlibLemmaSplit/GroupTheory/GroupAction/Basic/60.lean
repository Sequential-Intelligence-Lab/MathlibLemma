import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma AddAction.orbit_subset_iff
    [AddMonoid G] [AddAction G α] {a b : α} :
    AddAction.orbit G a ⊆ AddAction.orbit G b ↔
      ∃ g : G, g +ᵥ a ∈ AddAction.orbit G b := by
  sorry
