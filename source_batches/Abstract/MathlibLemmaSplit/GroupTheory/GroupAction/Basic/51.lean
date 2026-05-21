import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.mem_fixedPoints_smul_set
    [Monoid M] [MulAction M α] {s : Set α} :
    s ⊆ MulAction.fixedPoints M α ↔
      ∀ g : M, g • s = s := by
  sorry

/-! ### Equivariant maps and fixed points -/
