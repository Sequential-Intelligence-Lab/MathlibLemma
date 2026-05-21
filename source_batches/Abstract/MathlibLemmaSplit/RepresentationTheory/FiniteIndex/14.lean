import Mathlib

-- 15. `coindToInd` is injective for faithful representations when the index is finite.
lemma coindToInd_injective_of_faithful
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) [FaithfulSMul S A] :
    Function.Injective (Rep.coindToInd A) := by
  sorry
