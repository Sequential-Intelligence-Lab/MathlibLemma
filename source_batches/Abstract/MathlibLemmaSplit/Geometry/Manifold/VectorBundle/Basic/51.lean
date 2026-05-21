import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 52. Smoothness of local trivialization inverse as a map on the fiber over x₀
lemma Trivialization.contMDiffAt_symm_fixed_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (x₀ : B) (hx₀ : x₀ ∈ e.baseSet) :
    ContMDiffAt 𝓘(𝕜, F) (IB.prod 𝓘(𝕜, F)) n
      (fun v : F ↦ e.toOpenPartialHomeomorph.symm (x₀, v)) 0 := by
  sorry
