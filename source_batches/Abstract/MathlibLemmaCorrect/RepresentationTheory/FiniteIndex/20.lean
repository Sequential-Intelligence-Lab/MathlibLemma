import Mathlib

-- 21. Naturality of `indCoindIso` under subgroup inclusion maps.
lemma indCoindIso_naturality_subgroup_inclusion
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} (hST : S ≤ T) [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)] [S.FiniteIndex] [T.FiniteIndex]
    (A : Rep k S) :
    ((Rep.indFunctor k S.subtype).map
        ((Action.restrictHom k hST).obj A)) ≫
      (Rep.indCoindIso ((Action.restrictHom k hST).obj A)).hom =
    (Rep.indCoindIso A).hom ≫
      ((Rep.coindFunctor k S.subtype).map
        ((Action.restrictHom k hST).obj A)) := by
  sorry
