import Mathlib

-- 55. Induction respects inclusions of subgroups via transitivity.
lemma ind_transitivity
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) (hTG : T ≤ ⊤) [S.FiniteIndex] [T.FiniteIndex] :
    Rep.indFunctor k S.subtype ≅
      Rep.indFunctor k T.subtype ⋙
        (Action.restrictHom k hST).functor := by
  sorry
