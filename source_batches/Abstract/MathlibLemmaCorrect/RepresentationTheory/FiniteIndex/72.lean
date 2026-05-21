import Mathlib

-- 73. Induction of a trivial 1-dimensional representation is permutation representation on cosets.
lemma ind_trivial_is_permutation
    {k G : Type*} [Field k] [Group G]
    {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))] :
    (Rep.indFunctor k S.subtype).obj (Rep.trivial k S) ≅
      Rep.permRep k G (Quotient (QuotientGroup.rightRel S)) := by
  sorry
