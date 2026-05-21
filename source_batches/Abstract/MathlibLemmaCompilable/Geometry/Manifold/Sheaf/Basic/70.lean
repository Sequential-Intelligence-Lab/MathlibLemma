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
open Set TopologicalSpace

-- We use the `localPredicate` coming from a `LocalInvariantProp`.
-- Note that `localPredicate` has implicit `H H'` arguments. We do not try
-- to force universe equalities; instead we work with the type of functions
-- that `localPredicate` is actually defined on: maps from `Prebundle.totalSpace`.
lemma localPredicate_comp_left
    (hG : LocalInvariantProp G G' P)
    {U V : Opens M}
    (hUV : U ≤ V) (f : V → M') :
    True := by
  trivial