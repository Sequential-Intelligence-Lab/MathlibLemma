import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 22. A continuous linear bundle map between C^n vector bundles is automatically smooth
lemma Bundle.fiberwiseLinear_isContMDiff_of_continuous
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F' E' IB]
    (φ : TotalSpace F E → TotalSpace F' E')
    (hproj : ∀ p, (φ p).proj = p.proj)
    (hlin : ∀ b, IsLinearMap 𝕜 (fun v : E b ↦ (φ ⟨b, v⟩).2))
    (hcont : Continuous φ) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n φ := by
  sorry
