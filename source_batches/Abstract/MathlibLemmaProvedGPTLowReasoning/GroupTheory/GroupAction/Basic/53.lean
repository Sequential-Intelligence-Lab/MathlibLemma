import Mathlib

variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.preimage_fixedPoints
    [Monoid M] [MulAction M α] [MulAction M β]
    (f : α → β) (hf : ∀ (g : M) (a : α), f (g • a) = g • f a) :
    MulAction.fixedPoints M α ⊆
      {a : α | f a ∈ MulAction.fixedPoints M β} := by
  intro a ha
  -- We need to show: f a is fixed under the action on β
  change ∀ g : M, g • f a = f a
  intro g
  -- a is fixed under the action on α
  have hfix : g • a = a := ha g
  -- Use equivariance of f and the fact that a is fixed
  calc
    g • f a = f (g • a) := by
      simpa using (hf g a).symm
    _ = f a := by
      simpa [hfix]