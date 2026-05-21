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
-- 76
lemma localPredicate_closedUnder_pointwise
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (F : Set (U → M'))
    (hF : ∀ f ∈ F, ChartedSpace.LiftProp P f) :
    ∀ f ∈ F, (hG.localPredicate M M').pred f := by
  sorry
