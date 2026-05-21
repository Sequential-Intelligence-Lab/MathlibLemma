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
-- 93
lemma sheaf_section_comp_morphism
    (hG : LocalInvariantProp G G' P)
    (hG' : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f : (hG.sheaf M M').val.obj U) :
    (hG'.sheaf M M').val.obj U := by
  refine ⟨(f : (unop U) → M'), ?_⟩; sorry
