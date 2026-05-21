import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma Module.stabilizer_submodule_eq_bot_of_injective
    [Semiring R] [AddCommMonoid M] [Module R M]
    (S : Submodule R M)
    (hS : ∀ x ∈ S, (x : M) = 0 → x = 0) :
    MulAction.stabilizer Rˣ (S : Set M) = ⊥ := by
  sorry
