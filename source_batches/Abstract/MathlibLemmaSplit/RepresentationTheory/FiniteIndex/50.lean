import Mathlib

-- 51. Coinduction commutes with base change for finite index subgroups.
lemma coind_baseChange_commute
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex] :
    (Rep.coindFunctor k S.subtype ⋙ Rep.baseChangeFunctor k k' _) ≅
      (Rep.baseChangeFunctor k k' _) ⋙ (Rep.coindFunctor k' S.subtype) := by
  sorry
