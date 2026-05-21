import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma Module.fixedPoints_submodule_eq_top_of_surjective
    [Semiring R] [AddCommMonoid M] [Module R M]
    (S : Submodule R M)
    (hS : ∀ x : S, ∃ r : R, r • (x : M) = 0) :
    (MulAction.fixedPoints Rˣ (S : Set M)) = Set.univ := by
  sorry
