import Mathlib

-- 31. Restriction of an induced representation decomposes into coset-translates.
lemma res_ind_decompose
    {k G : Type*} [CommRing k] [Group G] {S T : Subgroup G}
    [Fintype (Quotient (QuotientGroup.rightRel S))] (A : Rep k S) :
    (Rep.Action.res _ T.subtype).obj ((Rep.indFunctor k S.subtype).obj A) ≅
      ⨁ g : Quotient (QuotientGroup.rightRel S),
        (Action.conjRestrict k g.out⁻¹).obj
          ((Rep.Action.res _ (S.subtype)).obj A) := by
  sorry
