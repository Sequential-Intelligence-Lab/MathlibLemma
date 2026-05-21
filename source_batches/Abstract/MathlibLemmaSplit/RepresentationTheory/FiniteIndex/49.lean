import Mathlib

-- 50. Compatibility of `indToCoind` with scalar extension.
lemma indToCoind_smul_baseChange
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) :
    Algebra.linearMap k k' ∘ₗ (Rep.indToCoind A) =
      (Rep.indToCoind (Rep.baseChange k' A)) ∘ₗ
        (Algebra.linearMap k k') := by
  sorry
