import Mathlib

-- 95. Induction is left adjoint to restriction via `indResAdjunction`.
lemma ind_is_left_adjoint_to_res
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    Rep.indFunctor k S.subtype ⊣ Action.res k S.subtype :=
  Rep.indResAdjunction k S.subtype
