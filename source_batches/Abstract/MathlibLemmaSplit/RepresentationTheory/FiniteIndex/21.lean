import Mathlib

-- 22. Compatibility of `indCoindNatIso` with composition of subgroup inclusions.
lemma indCoindNatIso_comp_subtype
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} :
    Rep.indCoindNatIso k (S ⊓ T) =
      (Rep.indCoindNatIso k S).whiskerRight _ ≪≫
      (Rep.indCoindNatIso k T) := by
  sorry
