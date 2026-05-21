import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 18. Characterization of smooth fiberwise linear bundle maps via coordinates
lemma Bundle.contMDiff_fiberwiseLinear_iff_coord_smooth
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
    (L : ∀ x, E x →ₗ[𝕜] E' x) :
    (ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, L p.proj p.2⟩)) ↔
    ∀ (e : Trivialization F (π F E)) (e' : Trivialization F' (π F' E')),
      ContMDiffOn IB 𝓘(𝕜, F' →L[𝕜] F') n
        (fun b ↦ (LinearIsometry.isometry _)) (e.baseSet ∩ e'.baseSet) := by
  sorry
