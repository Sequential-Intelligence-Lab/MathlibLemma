import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 36. Smoothness of bundle product map between total spaces
lemma Bundle.contMDiff_prod_totalSpace_map
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ : Type*) [NormedAddCommGroup F₁] [NormedSpace 𝕜 F₁]
    (F₂ : Type*) [NormedAddCommGroup F₂] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) [∀ x, TopologicalSpace (E₁ x)]
    (E₂ : B → Type*) [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f₁ : TotalSpace F E → TotalSpace F₁ E₁)
    (f₂ : TotalSpace F E → TotalSpace F₂ E₂)
    (hf₁ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F₁)) n f₁)
    (hf₂ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F₂)) n f₂) :
    ContMDiff (IB.prod 𝓘(𝕜, F))
      ((IB.prod 𝓘(𝕜, F₁)).prod (IB.prod 𝓘(𝕜, F₂))) n
      (fun p ↦ (f₁ p, f₂ p)) := by
  sorry
