import Mathlib

lemma groupHomology.functor_exact_preserves_shortExact
    {k G : Type _} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    ShortExact (X.map F) := by
  sorry
