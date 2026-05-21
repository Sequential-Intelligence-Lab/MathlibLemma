import Mathlib

lemma groupHomology.coresNatTrans_iso_of_groupIso
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (e : G ≃* H) (n : ℕ) :
    (Action.res (ModuleCat k) (e.symm : H →* G) ⋙ groupHomology.functor k G n) ≅
      groupHomology.functor k H n := by
  sorry
