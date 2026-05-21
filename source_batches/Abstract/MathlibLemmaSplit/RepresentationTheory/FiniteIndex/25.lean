import Mathlib

-- 26. Frobenius reciprocity via `coindResAdjunction` as equality of hom-sets.
lemma hom_equiv_coind_res_cardinality
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (B : Rep k G) :
    Fintype.card ((Rep.coindFunctor k S.subtype).obj A ⟶ B) =
      Fintype.card (A ⟶ (Rep.Action.res _ S.subtype).obj B) := by
  sorry
