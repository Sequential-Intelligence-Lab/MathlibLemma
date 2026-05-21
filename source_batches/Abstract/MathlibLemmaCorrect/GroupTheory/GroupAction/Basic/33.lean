import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.stabilizer_subtype
    [Group G] [MulAction G α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g x, p x → p (g • x)) (a : {x // p x}) :
    MulAction.stabilizer G (a : α) ≤ MulAction.stabilizer G a := by
  sorry
