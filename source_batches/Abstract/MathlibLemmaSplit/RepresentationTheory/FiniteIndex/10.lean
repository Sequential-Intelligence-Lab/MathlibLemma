import Mathlib

-- 11. `indToCoind` is compatible with tensor product of representations.
lemma indToCoind_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    [DecidableRel (QuotientGroup.rightRel S)]
    (A B : Rep k S) :
    Rep.indToCoind (A ⊗ᵣ B) =
      (Rep.indToCoind A).tensor (Rep.indToCoind B) := by
  sorry
