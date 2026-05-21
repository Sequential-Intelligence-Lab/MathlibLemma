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
-- 42
lemma sheaf_restrict_top
    (hG : LocalInvariantProp G G' P)
    (U : Opens (TopCat.of M)) :
    (hG.sheaf M M').val.obj (op U) ≃
      { f : (⊤ : Opens (TopCat.of M)) → M' //
          ChartedSpace.LiftProp P f ∧
          ∀ x : (⊤ : Opens (TopCat.of M)), x.1 ∈ U → True } := by
  sorry
