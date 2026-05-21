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
-- 98
lemma sheaf_section_inhabited_of_inhabited_codomain
    (hG : LocalInvariantProp G G' P)
    [Inhabited M']
    (U : (Opens (TopCat.of M))ᵒᵖ) :
    Inhabited ((hG.sheaf M M').val.obj U) := by
  classical
  refine ⟨⟨fun _ => default, ?_⟩⟩
  sorry
