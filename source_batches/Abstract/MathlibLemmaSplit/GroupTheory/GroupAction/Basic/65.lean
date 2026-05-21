import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma AddAction.map_fixedPoints
    [AddMonoid G] [AddAction G α] [AddAction G β]
    (f : α → β) (hf : ∀ g a, f (g +ᵥ a) = g +ᵥ f a) :
    f '' AddAction.fixedPoints G α ⊆
      AddAction.fixedPoints G β := by
  sorry
