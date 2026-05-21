import Mathlib


universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type v) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite
-- 61
lemma sheaf_map_res_res
    (hG : LocalInvariantProp G G' P)
    {U V W : (Opens (TopCat.of M))ᵒᵖ}
    (iUV : U ⟶ V) (iVW : V ⟶ W)
    (f : (hG.sheaf M M').val.obj W) :
    (hG.sheaf M M').val.map iUV ((hG.sheaf M M').val.map iVW f) =
      (hG.sheaf M M').val.map (iUV ≫ iVW) f := by
  sorry
