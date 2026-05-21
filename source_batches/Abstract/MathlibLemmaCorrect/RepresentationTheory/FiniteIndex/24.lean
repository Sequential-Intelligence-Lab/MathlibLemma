import Mathlib

-- 25. Frobenius reciprocity via `resIndAdjunction` as equality of hom-sets.
lemma hom_equiv_res_ind_cardinality
    {k G : Type*} [Field k] [Group G] {S : Subgroup G}
    [Fintype G] [Fintype S] [S.FiniteIndex]
    (A : Rep k S) (B : Rep k G) :
    Fintype.card (A ⟶ (Rep.Action.res _ S.subtype).obj B) =
      Fintype.card ((Rep.indFunctor k S.subtype).obj A ⟶ B) := by
  sorry
