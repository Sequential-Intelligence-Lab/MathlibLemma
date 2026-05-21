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
-- 84
lemma liftProp_of_comp_equiv
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} (e : U ≃ U)
    (f : U → M')
    (hf : ChartedSpace.LiftProp P (fun x => f (e x))) :
    ChartedSpace.LiftProp P f := by
  sorry
