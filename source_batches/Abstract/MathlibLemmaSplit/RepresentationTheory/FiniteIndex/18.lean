import Mathlib

-- 19. `indCoindIso` is compatible with duals of finite-dimensional representations.
lemma indCoindIso_dual
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) [FiniteDimensional k A] :
    (Rep.indCoindIso Aᵐᵒᵖ).symm =
      ((Rep.indCoindIso A).dual) := by
  sorry
