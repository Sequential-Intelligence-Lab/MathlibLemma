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
-- 80
lemma sheaf_section_eq_of_eqOn_univ
    (hG : LocalInvariantProp G G' P)
    (f g : (hG.sheaf M M').val.obj (op (⊤ : Opens (TopCat.of M))))
    (h : (f : _ → M') = g) :
    f = g := by
  ext x; simpa using congrArg (fun h => h x) h
