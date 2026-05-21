import Mathlib

lemma Rep.Tor_zero_is_coinvariantsTensor
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) :
    ((Rep.Tor k G 0).obj X).obj Y ≅
      (Rep.coinvariantsTensor k G).obj X.obj Y := by
  sorry
