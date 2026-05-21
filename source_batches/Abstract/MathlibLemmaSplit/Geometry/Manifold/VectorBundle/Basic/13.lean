import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 14. Smoothness of projection from product bundle to first bundle
lemma Bundle.contMDiff_proj_fst_prod
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ : Type*) [NormedAddCommGroup F₁] [NormedSpace 𝕜 F₁]
    (F₂ : Type*) [NormedAddCommGroup F₂] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [Bundle.FiberBundle F₁ E₁]
    (E₂ : B → Type*) [∀ x, TopologicalSpace (E₂ x)] [Bundle.FiberBundle F₂ E₂]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [TopologicalSpace (TotalSpace (F₁ × F₂) (E₁ ×ᵇ E₂))]
    [ChartedSpace (HB) B]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F₁ × F₂)) (IB.prod 𝓘(𝕜, F₁)) n
      (fun p : TotalSpace (F₁ × F₂) (E₁ ×ᵇ E₂) ↦
        (p.proj, (Trivialization.snd (Bundle.Trivial.trivialization B F₁)) ?_)) := by
  sorry
