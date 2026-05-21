import Mathlib


universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type u) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

lemma sheaf_section_comp_eq
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (φ ψ : M' → M')
    (hφψ : φ = ψ) :
    (fun x => φ (f x)) = fun x => ψ (f x) := by
  -- We prove equality of functions by extensionality.
  funext x
  -- Now the goal is: φ (f x) = ψ (f x), which follows from hφψ.
  simpa [hφψ]
