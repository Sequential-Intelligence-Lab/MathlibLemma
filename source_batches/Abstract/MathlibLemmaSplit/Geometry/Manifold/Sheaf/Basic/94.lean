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
-- 95
lemma sheaf_section_image_eq
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U) :
    range (f : (unop U) → M') =
      {y | ∃ x : unop U, f x = y} := by
  ext y; constructor <;> intro hy
  · simpa [range] using hy
  · rcases hy with ⟨x, rfl⟩; exact ⟨x, rfl⟩
