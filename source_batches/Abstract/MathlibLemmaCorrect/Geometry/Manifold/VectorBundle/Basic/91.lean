import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 92. Smoothness of the projection from Whitney sum to each factor total space
lemma Bundle.contMDiff_whitneySum_proj_fst
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    (F₁ F₂ : Type*) [NormedAddCommGroup F₁] [NormedAddCommGroup F₂]
    [NormedSpace 𝕜 F₁] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) (E₂ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [TopologicalSpace (TotalSpace (F₁ × F₂) (fun x ↦ E₁ x × E₂ x))]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [FiberBundle (F₁ × F₂) (fun x ↦ E₁ x × E₂ x)]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [VectorBundle 𝕜 (F₁ × F₂) (fun x ↦ E₁ x × E₂ x)]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB]
    [ContMDiffVectorBundle n (F₁ × F₂) (fun x ↦ E₁ x × E₂ x) IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F₁ × F₂)) (IB.prod 𝓘(𝕜, F₁)) n
      (fun p : TotalSpace (F₁ × F₂) (fun x ↦ E₁ x × E₂ x) ↦
        ⟨p.proj, (p.2.1)⟩) := by
  sorry
