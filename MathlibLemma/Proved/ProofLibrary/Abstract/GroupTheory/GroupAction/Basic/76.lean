import Mathlib

variable {G α β : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/

lemma MulAction.orbit_image_eq_of_surjective
    [Group G] [Mul G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ (g : G) (a : α), f (g • a) = g • f a)
    (hsurj : Function.Surjective f) (a : α) :
    f '' MulAction.orbit G a = MulAction.orbit G (f a) := by
  -- `hsurj` is unused but kept to match the statement
  ext b
  constructor
  · intro hb
    rcases hb with ⟨x, hx, rfl⟩
    rcases hx with ⟨g, rfl⟩
    -- Now the goal is: f (g • a) ∈ MulAction.orbit G (f a)
    change ∃ g' : G, g' • f a = f (g • a)
    refine ⟨g, ?_⟩
    simpa [hf g a]
  · intro hb
    rcases hb with ⟨g, rfl⟩
    -- We want: g • f a ∈ f '' MulAction.orbit G a
    refine ⟨g • a, ?_, ?_⟩
    · -- show g • a ∈ MulAction.orbit G a
      exact ⟨g, rfl⟩
    · -- show f (g • a) = g • f a
      simpa [hf g a]
