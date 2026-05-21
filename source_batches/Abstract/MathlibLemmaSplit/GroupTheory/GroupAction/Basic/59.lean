import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma Module.fixedPoints_eq_bot_iff
    [Semiring R] [AddCommMonoid M] [Module R M] :
    (Submodule.restrictScalars R
      (Submodule.subtype (Submodule.bot : Submodule R M))).range =
        ⊥ ↔
      MulAction.fixedPoints R M = {0} := by
  sorry

/-! ### Additive action variants and interactions -/
