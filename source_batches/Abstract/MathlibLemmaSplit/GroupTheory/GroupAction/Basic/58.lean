import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma Module.stabilizer_span_singleton
    [Semiring R] [AddCommMonoid M] [Module R M] (x : M) :
    MulAction.stabilizer Rˣ (LinearSpan R ({x} : Set M)) =
      ⊥ := by
  sorry
