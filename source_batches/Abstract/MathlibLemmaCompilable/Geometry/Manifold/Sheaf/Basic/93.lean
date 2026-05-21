import Mathlib

universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}

-- Use one universe for both manifolds to avoid mismatches
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type u) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

lemma sheaf_eq_of_localPredicate_eq
    (hG hG' : LocalInvariantProp G G' P)
    (h : hG.localPredicate (M := M) (M' := M') =
         hG'.localPredicate (M := M) (M' := M')) :
    hG.sheaf (M := M) (M' := M') =
      hG'.sheaf (M := M) (M' := M') := by
  sorry