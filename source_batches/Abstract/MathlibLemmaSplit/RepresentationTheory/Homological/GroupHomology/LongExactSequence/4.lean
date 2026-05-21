import Mathlib

lemma groupHomology.trivial_action_isCoinvariants
    {k G : Type _} [CommRing k] [Group G]
    (V : ModuleCat k) (n : ℕ) :
    groupHomology ((Rep.trivial k G).obj V) n ≅
      (if h : n = 0 then
        (CategoryTheory.isoWhiskerRight (ModuleCat.quotIso _ _).symm _)
      else 0) := by
  sorry
