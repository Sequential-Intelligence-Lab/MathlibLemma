import Mathlib

-- 81. `indToCoind` is compatible with taking invariants under S.
lemma indToCoind_invariants
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) :
    ((A ≃ₗ[k] A^S).toLinearMap) ∘ₗ (Rep.indToCoind A) =
      (Rep.indToCoind (A^S)) ∘ₗ ((A ≃ₗ[k] A^S).toLinearMap) := by
  sorry
