import Mathlib

-- 74. Coinduction of a trivial 1-dimensional representation is the dual permutation representation.
lemma coind_trivial_is_dual_permutation
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))] :
    (Rep.coindFunctor k S.subtype).obj (Rep.trivial k S) ≅
      (Rep.permRep k G (Quotient (QuotientGroup.rightRel S)))ᵐᵒᵖ := by
  sorry
