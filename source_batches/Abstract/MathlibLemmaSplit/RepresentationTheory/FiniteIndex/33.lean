import Mathlib

-- 34. Behaviour of `indToCoind` with respect to inflation from quotient group.
lemma indToCoind_inflation
    {k G : Type*} [CommRing k] [Group G]
    {S N : Subgroup G} (hN : N ⊆ S) [Normal N]
    [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k (S.comap (QuotientGroup.mk' N))) :
    Rep.indToCoind A =
      (Rep.indToCoind ((Action.inflation k hN).obj A)) := by
  sorry
