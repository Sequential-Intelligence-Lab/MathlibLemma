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
-- 90
lemma sheaf_section_eq_of_eqOn_dense
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (S : Set (unop U)) (hS : Dense S)
    (f g : (hG.sheaf M M').val.obj U)
    (h : ∀ x ∈ S, f x = g x) :
    f = g := by
  sorry
