import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma MulAction.orbit_subtype_eq
    [Group G] [MulAction G α] (p : α → Prop) [DecidablePred p]
    (hp : ∀ g (x : α), p x → p (g • x)) (a : {x // p x}) :
    Subtype.val '' MulAction.orbit G a = MulAction.orbit G (a : α) := by
  sorry
