import Mathlib

-- 18. `indCoindIso` respects tensor products.
lemma indCoindIso_tensor
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [S.FiniteIndex]
    (A B : Rep k S) :
    Rep.indCoindIso (A ⊗ᵣ B) =
      (Rep.indCoindIso A).tensorIso (Rep.indCoindIso B) := by
  sorry
