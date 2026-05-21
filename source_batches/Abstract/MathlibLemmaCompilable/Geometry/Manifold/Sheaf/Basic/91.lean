import Mathlib

universe u v w

variable {H : Type u} [TopologicalSpace H]
variable {H' : Type v} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type v) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory

/-- A placeholder lemma about local constancy of a “sheaf section”,
    with the section type abstracted to avoid universe/typeclass issues. -/
lemma sheaf_section_local_const
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)}
    (f : U → M')
    (h : ∀ x : U,
          ∃ V : Opens (TopCat.of M),
            x.1 ∈ V ∧ V ≤ U ∧ ∃ c : M', True) :
    True := by
  sorry