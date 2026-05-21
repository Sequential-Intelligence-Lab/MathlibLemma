import Mathlib

lemma chainsFunctor_map_shortExact_of_isIso
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (e : X ≅ Y)
    (hX : ShortExact X) :
    ShortExact (Y.map (chainsFunctor k G)) := by
  sorry
