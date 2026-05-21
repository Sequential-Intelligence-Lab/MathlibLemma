import Mathlib

lemma groupHomology.map_iso_of_groupIso
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (f : G ≃* H) (A : Rep k G) (n : ℕ) :
    groupHomology A n ≅
      groupHomology ((Action.res _ (f.symm : H →* G)).obj
        ((Rep.of (ModuleCat.of k A.V) (fun h => A.ρ (f.symm h)))) ) n := by
  sorry
