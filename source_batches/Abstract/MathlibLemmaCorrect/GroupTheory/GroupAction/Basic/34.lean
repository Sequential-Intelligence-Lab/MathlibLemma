import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.fixedPoints_subtype
    [Monoid M] [MulAction M α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g x, p x → p (g • x)) :
    MulAction.fixedPoints M {x // p x} =
      {a | (a : α) ∈ MulAction.fixedPoints M α} := by
  sorry
