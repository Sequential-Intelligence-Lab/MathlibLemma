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
-- 37
lemma sheaf_section_support_closed
    (hG : LocalInvariantProp G G' P)
    [T1Space M'] (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    IsClosed {x : unop U | f x = (Classical.choice ?_) } := by
  sorry
