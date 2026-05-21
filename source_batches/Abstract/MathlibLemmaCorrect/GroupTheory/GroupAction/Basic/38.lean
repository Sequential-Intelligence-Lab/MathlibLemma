import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.quotient_orbitRel_pretransitive
    [Group G] [MulAction G α] :
    IsPretransitive G (MulAction.orbitRel.Quotient G α) := by
  sorry
