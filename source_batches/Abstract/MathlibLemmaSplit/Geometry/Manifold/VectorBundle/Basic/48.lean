import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 49. Smoothness of fiberwise norm in a Riemannian vector bundle
lemma Bundle.contMDiff_fiber_norm
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (normF : F → ℝ)
    (hnorm : ContDiff 𝕜 n normF) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, ℝ) n
      (fun p : TotalSpace F E ↦ normF p.2) := by
  sorry
