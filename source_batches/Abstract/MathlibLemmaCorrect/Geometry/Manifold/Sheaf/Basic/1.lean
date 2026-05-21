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
-- 2
lemma localPredicate_pred_mk_subtype
    (hG : LocalInvariantProp G G' P) {U : Opens (TopCat.of M)}
    (f : U → M') :
    (hG.localPredicate M M').pred (fun x => f x) ↔ ChartedSpace.LiftProp P f := by
  sorry
