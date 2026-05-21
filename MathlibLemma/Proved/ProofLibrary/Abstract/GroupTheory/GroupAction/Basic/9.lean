import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_eq_singleton_iff [Monoid M] [MulAction M α] {a : α} :
    MulAction.orbit M a = {a} ↔ a ∈ MulAction.fixedPoints M α := by
  constructor
  · intro h
    -- Show that every element of M fixes a
    have hfix : ∀ m : M, m • a = a := by
      intro m
      have hm : m • a ∈ MulAction.orbit M a := ⟨m, rfl⟩
      have hm' : m • a ∈ ({a} : Set α) := by
        simpa [h] using hm
      -- membership in a singleton gives equality
      simpa using hm'
    -- Rewrite fixedPoints and use hfix
    simpa [MulAction.fixedPoints] using hfix
  · intro h
    -- Extract the "fixedness" condition from membership in fixedPoints
    have hfix : ∀ m : M, m • a = a := by
      simpa [MulAction.fixedPoints] using h
    -- Prove set equality by extensionality
    ext x
    constructor
    · intro hx
      rcases hx with ⟨m, rfl⟩
      -- m • a = a, so element of orbit is exactly a
      have := hfix m
      simpa [this]
    · intro hx
      -- From membership in a singleton, get x = a
      have hx' : x = a := by
        simpa using hx
      -- So it suffices to show a ∈ orbit M a
      subst hx'
      refine ⟨1, ?_⟩
      simp
