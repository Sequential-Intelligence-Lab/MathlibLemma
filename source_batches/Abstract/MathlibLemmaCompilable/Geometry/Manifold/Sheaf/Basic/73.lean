import Mathlib

universe u v w

variable {H : Type u} [TopologicalSpace H]
variable {H' : Type v} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type w) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type w) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

lemma sheaf_section_mem_subtype
    (hG : LocalInvariantProp G G' P)
    (U : (Opens M)ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    True :=
by
  sorry