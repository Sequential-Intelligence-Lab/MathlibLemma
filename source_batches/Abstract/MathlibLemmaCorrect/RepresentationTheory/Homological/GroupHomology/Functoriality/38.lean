import Mathlib

-- 7. Corestriction natural transformation properties

lemma groupHomology.coresNatTrans_comp
    {k G H K : Type*} [CommRing k] [Group G] [Group H] [Group K]
    (f : G →* H) (g : H →* K) (n : ℕ) :
    (Action.res (ModuleCat k) f ⋙ groupHomology.functor k G n).mapNatTrans
        (groupHomology.coresNatTrans (k := k) (G := H) (H := K) g n) ≫
      groupHomology.coresNatTrans (k := k) (G := G) (H := K) (g.comp f) n =
    groupHomology.coresNatTrans (k := k) (G := G) (H := H) f n ≫
      (groupHomology.coresNatTrans (k := k) (G := H) (H := K) g n) := by
  sorry
