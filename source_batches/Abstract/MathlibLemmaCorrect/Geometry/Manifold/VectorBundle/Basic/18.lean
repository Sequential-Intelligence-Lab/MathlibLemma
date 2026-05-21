import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 19. Smoothness of zero section expressed in any trivialization
lemma Trivialization.contMDiff_zeroSection_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn IB 𝓘(𝕜, F) n
      (fun x ↦ (e (Bundle.zeroSection F E x)).2) e.baseSet := by
  sorry
