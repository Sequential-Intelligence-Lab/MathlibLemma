import Mathlib

-- 54. Coinduction is compatible with restriction through inclusion of subgroups.
lemma coind_res_inclusion_comm
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (h : S ≤ T) [S.FiniteIndex] [T.FiniteIndex] :
    (Rep.coindFunctor k S.subtype) ≅
      (Action.restrictHom k h).op ⋙ (Rep.coindFunctor k T.subtype) := by
  sorry
