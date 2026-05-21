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

-- Minimal, compilable statement with `sorry` as requested.
lemma sheaf_section_eq_of_eqOn_univ
    (hG : LocalInvariantProp G G' P)
    (F : (Opens M)ᵒᵖ ⥤ Type v)
    (f g : F.obj (op (⊤ : Opens M)))
    (h : f = g) :
    f = g := by
  sorry