import Mathlib


variable {M G H R α β γ δ : Type*}

/-! ### Basic orbit / fixed point / stabilizer lemmas -/
lemma Module.smul_stabilizer_subset
    [Semiring R] [AddCommMonoid M] [Module R M]
    (x : M) :
    (Subsemiring.top R).toSubmonoid.map
      (MonoidHom.comp (IsScalarTower.toMonoidHom R R M)
        (MonoidHom.id _)) ≤
      MulAction.stabilizer Rˣ x := by
  sorry
