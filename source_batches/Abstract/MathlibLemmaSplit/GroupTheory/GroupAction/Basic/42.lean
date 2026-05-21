import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_le_of_smul_eq
    [Group G] [MulAction G α] {a b : α} {g : G}
    (h : g • a = b) :
    g ⁻¹ • (MulAction.stabilizer G b) • g ≤
      MulAction.stabilizer G a := by
  sorry
