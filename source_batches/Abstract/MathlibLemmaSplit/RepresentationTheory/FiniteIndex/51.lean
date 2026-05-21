import Mathlib

-- 52. Induction commutes with base change for finite index subgroups.
lemma ind_baseChange_commute
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.indFunctor k S.subtype ⋙ Rep.baseChangeFunctor k k' _) ≅
      (Rep.baseChangeFunctor k k' _) ⋙ (Rep.indFunctor k' S.subtype) := by
  sorry
