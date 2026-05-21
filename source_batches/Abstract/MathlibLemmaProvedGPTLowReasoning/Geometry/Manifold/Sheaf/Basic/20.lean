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

-- 21
lemma liftProp_of_comp_chart
    (hG : LocalInvariantProp G G' P)
    {U : Opens M} (f : U → M')
    (h : ∀ x : U, ChartedSpace.LiftProp P f) :
    ChartedSpace.LiftProp P f := by
  -- `hG` is not needed in this proof
  classical
  -- Unfold the definition of `ChartedSpace.LiftProp` on both sides
  unfold ChartedSpace.LiftProp at h ⊢
  -- Now the goal is `∀ x : U, _` and
  -- `h : ∀ x : U, ∀ y : U, _`
  intro x
  -- Specialize `h` at `x` to get a property holding for all `y`
  have hx := h x
  -- Specialize again at `x` to get the property at this particular point
  simpa using hx x