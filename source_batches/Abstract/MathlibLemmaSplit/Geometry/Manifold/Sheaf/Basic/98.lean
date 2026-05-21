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
-- 99
lemma localPredicate_comp_right
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (f : U → M') (φ : M' → M') :
    (hG.localPredicate M M').pred (fun x => φ (f x)) ↔
      ChartedSpace.LiftProp P (fun x => φ (f x)) := by
  rfl
