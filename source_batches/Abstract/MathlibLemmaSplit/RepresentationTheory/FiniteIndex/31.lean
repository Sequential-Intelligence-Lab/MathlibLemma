import Mathlib

-- 32. Induction from `S` to `G` followed by restriction to `S` contains `A` as summand.
lemma ind_res_contains_subrepresentation
    {k G : Type*} [Field k] [Group G] {S : Subgroup G} [Fintype (Quotient (QuotientGroup.rightRel S))]
    (A : Rep k S) :
    Nonempty (A ⟶
      (Rep.Action.res _ S.subtype).obj ((Rep.indFunctor k S.subtype).obj A)) := by
  sorry
