import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.nontrivial_of_two_orbits
    [Group G] [MulAction G α] {a b : α}
    (h : a ∉ MulAction.orbit G b) :
    Nontrivial α := by
  -- `b` is always in its own orbit
  have hb : b ∈ MulAction.orbit G b := ⟨1, by simp⟩
  -- Use `a` and `b` as distinct elements
  refine ⟨⟨a, b, ?_⟩⟩
  intro h_eq
  -- If `a = b`, then `a` is also in the orbit of `b`, contradiction
  have : a ∈ MulAction.orbit G b := by
    simpa [h_eq] using hb
  exact h this

/-! ### Miscellaneous -/
