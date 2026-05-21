import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 66. Smoothness of local frame map in coordinates
lemma Bundle.contMDiff_localFrame_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (v : Fin (FiniteDimensional.finrank 𝕜 F) → ∀ x, E x)
    (hv : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (v i x))) :
    ∀ (e : Trivialization F (π F E)) [MemTrivializationAtlas e],
      ContMDiff IB 𝓘(𝕜, (Fin (FiniteDimensional.finrank 𝕜 F) → F)) n
        (fun x ↦ fun i ↦ (e ⟨x, v i x⟩).2) := by
  sorry
