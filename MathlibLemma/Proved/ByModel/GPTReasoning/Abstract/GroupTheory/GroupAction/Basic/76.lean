import Mathlib

variable {G α β : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/

lemma MulAction.orbit_image_eq_of_surjective
    [Group G] [Mul G] [MulAction G α] [MulAction G β]
    (f : α → β) (hf : ∀ (g : G) (a : α), f (g • a) = g • f a)
    (hsurj : Function.Surjective f) (a : α) :
    f '' MulAction.orbit G a = MulAction.orbit G (f a) := by
  ext y
  constructor
  · -- `⊆` direction
    intro hy
    rcases hy with ⟨x, hx_mem, rfl⟩
    rcases hx_mem with ⟨g, rfl⟩
    refine ⟨g, ?_⟩
    -- need: g • f a = f (g • a)
    simpa [hf g a]
  · -- `⊇` direction
    intro hy
    rcases hy with ⟨g, rfl⟩
    -- need: g • f a ∈ f '' orbit G a
    refine ⟨g • a, ?_, ?_⟩
    · -- show g • a ∈ orbit G a
      exact ⟨g, rfl⟩
    · -- show f (g • a) = g • f a
      simpa [hf g a]