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
-- 87
lemma sheaf_section_restrict_eq_self
    (hG : LocalInvariantProp G G' P)
    (U : Opens (TopCat.of M)) :
    (hG.sheaf M M').val.map (𝟙 (op U)) = 𝟙 _ := by
  ext X f x; rfl
