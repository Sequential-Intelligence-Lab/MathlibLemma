import Mathlib

-- 23. Induction-coinduction natural iso respects isomorphisms of subgroups.
lemma indCoindNatIso_congr_subgroup
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (e : S ≃* T)
    [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)]
    [S.FiniteIndex] [T.FiniteIndex] :
    (Rep.indCoindNatIso k S).app ((Action.equivSubgroup k e).functor.obj _) =
      (Rep.indCoindNatIso k T).app _ := by
  sorry
