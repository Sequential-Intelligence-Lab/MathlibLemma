import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 61. Smoothness of lifting a base map along a trivialization
lemma Trivialization.contMDiff_lift_base_map
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (v : M → F) (hv : ContMDiff IM 𝓘(𝕜, F) n v) :
    ContMDiff IM (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ e.toOpenPartialHomeomorph.symm (f x, v x)) := by
  sorry
