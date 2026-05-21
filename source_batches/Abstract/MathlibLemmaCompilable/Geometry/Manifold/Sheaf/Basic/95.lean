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

-- A compilable version of the lemma, with a `sorry` proof as requested.
lemma sheaf_section_preimage_const
    (hG : LocalInvariantProp G G' P)
    {U : Opens M}
    (f : U → M') (c : M') :
    {x : U | f x = c} =
      (fun x : U => f x) ⁻¹' {c} := by
  sorry