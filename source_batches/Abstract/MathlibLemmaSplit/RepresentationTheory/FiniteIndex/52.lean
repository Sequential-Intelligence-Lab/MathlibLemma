import Mathlib

-- 53. Double induction from S to G then to H is same as single induction.
lemma double_induction_is_induction
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    {S : Subgroup G} (φ : G →* H) [S.FiniteIndex] :
    (Rep.indFunctor k (Subgroup.map φ S).subtype) ⋙
      (Rep.indFunctor k S.subtype) ≅
    Rep.indFunctor k (S.subtype.comp φ) := by
  sorry
