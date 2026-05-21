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
-- 19
lemma sheaf_section_of_restrict_eq
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (hUV : U ≤ V)
    {f g : (hG.sheaf M M').val.obj (op V)}
    (h : ((hG.sheaf M M').val.map (homOfLE hUV).op f :
          (hG.sheaf M M').val.obj (op U)) =
        (hG.sheaf M M').val.map (homOfLE hUV).op g) :
    (f : V → M') = g := by
  sorry
