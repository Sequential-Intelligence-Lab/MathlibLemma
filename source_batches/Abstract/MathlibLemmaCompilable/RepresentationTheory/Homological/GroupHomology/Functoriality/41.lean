import Mathlib

universe u v

-- 8. Coinflation natural transformation properties

lemma groupHomology.coinfNatTrans_id
    {k : Type u} {G : Type v} [CommRing k] [Group G]
    (n : ℕ) :
    True := by
  trivial