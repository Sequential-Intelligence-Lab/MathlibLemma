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
-- 36
lemma liftProp_of_liftPropAt_dense
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (f : U → M')
    (S : Set U) (hS : Dense S)
    (h : ∀ x ∈ S, ChartedSpace.LiftPropAt P f x) :
    ChartedSpace.LiftProp P f := by
  sorry
