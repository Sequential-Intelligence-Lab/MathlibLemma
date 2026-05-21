import Mathlib

-- 82. `coindToInd` is compatible with taking coinvariants under S.
lemma coindToInd_coinvariants
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    ((A ⧸ (A.subspaceInvariants S)).subtype) ∘ₗ
      (Rep.coindToInd A) =
      (Rep.coindToInd (A ⧸ (A.subspaceInvariants S))) ∘ₗ
        ((A ⧸ (A.subspaceInvariants S)).subtype) := by
  sorry
