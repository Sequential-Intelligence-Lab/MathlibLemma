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
-- 50
lemma sheaf_section_equalizer
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (φ ψ : M' → M') :
    { f : (hG.sheaf M M').val.obj U //
        ∀ x, φ (f x) = ψ (f x) } ≃
      { f : (unop U) → M' //
        ChartedSpace.LiftProp P f ∧ ∀ x, φ (f x) = ψ (f x) } := by
  sorry
