import Mathlib

-- 56. Coinduction transitivity.
lemma coind_transitivity
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) (hTG : T ≤ ⊤) [S.FiniteIndex] [T.FiniteIndex] :
    Rep.coindFunctor k S.subtype ≅
      Rep.coindFunctor k T.subtype ⋙
        (Action.restrictHom k hST).functor := by
  sorry
