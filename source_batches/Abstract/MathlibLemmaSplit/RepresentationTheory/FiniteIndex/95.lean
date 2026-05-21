import Mathlib

-- 96. Coinduction is right adjoint to restriction via `resCoindAdjunction`.
lemma coind_is_right_adjoint_to_res
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    Action.res k S.subtype ⊣ Rep.coindFunctor k S.subtype :=
  Rep.resCoindAdjunction k S.subtype
