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
-- 89
lemma sheaf_section_res_antisymm
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V) (hVU : V ≤ U)
    (f : (hG.sheaf M M').val.obj (op V)) :
    (hG.sheaf M M').val.map (homOfLE hUV).op f =
      (hG.sheaf M M').val.map (homOfLE hVU).op
        ((hG.sheaf M M').val.map (homOfLE hUV).op f) := by
  sorry
