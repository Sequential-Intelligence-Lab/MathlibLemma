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
-- 88
lemma sheaf_section_comp_res
    (hG : LocalInvariantProp G G' P)
    {U V W : Opens (TopCat.of M)} (hUV : U ≤ V) (hVW : V ≤ W)
    (f : (hG.sheaf M M').val.obj (op W)) (x : U) :
    ((hG.sheaf M M').val.map (homOfLE hUV).op
      ((hG.sheaf M M').val.map (homOfLE hVW).op f) : _) x =
    f ⟨x.1, (hVW (hUV x.2))⟩ := by
  rfl
