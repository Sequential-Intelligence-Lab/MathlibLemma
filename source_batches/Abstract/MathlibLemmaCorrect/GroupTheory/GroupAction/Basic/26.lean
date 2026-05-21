import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.surjective_orbit_map
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) (hsurj : Function.Surjective f) :
    ∀ b : β, ∃ a : α, MulAction.orbit G b = MulAction.orbit G (f a) := by
  sorry

/-! ### Products, sums, and subtypes -/
