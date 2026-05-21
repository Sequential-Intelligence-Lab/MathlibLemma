import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 25. Smoothness of composition of bundle charts with a base diffeomorphism
lemma FiberBundle.chartedSpace_chartAt_comp_base_diffeomorph
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    (f : B ≃ᵐ[𝕜] B') :
    ∀ x : TotalSpace F E,
      ContMDiffAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        (fun p ↦ (chartAt (ModelProd HB F) (⟨f p.proj, p.2⟩ : TotalSpace F (fun _ ↦ E (f.symm _))))) x := by
  sorry
