import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_eq_univ_iff [Group G] [MulAction G α] :
    MulAction.fixedPoints G α = Set.univ ↔
      ∀ g : G, ∀ a : α, g • a = a := by
  constructor
  · intro h g a
    -- From the equality of sets, every `a` is in the fixed points
    have ha_fixed : a ∈ MulAction.fixedPoints G α := by
      have : a ∈ (Set.univ : Set α) := by simp
      simpa [h] using this
    -- Now unfold membership in the fixed points
    exact ha_fixed g
  · intro h
    -- Show every `a` is in the fixed points
    apply Set.eq_univ_iff_forall.mpr
    intro a
    -- Membership is the predicate `∀ g, g • a = a`
    intro g
    exact h g a
