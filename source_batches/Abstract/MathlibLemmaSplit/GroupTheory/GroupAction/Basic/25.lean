import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.injective_orbit_map
    [Group G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ g a, f (g • a) = g • f a) (hinj : Function.Injective f) :
    Function.Injective fun a : α => MulAction.orbit G (f a) := by
  sorry
