import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 67. Smoothness of determinant of change of local frames
lemma Bundle.contMDiff_det_frame_change
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (v w : Fin (FiniteDimensional.finrank 𝕜 F) → ∀ x, E x)
    (hv : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (v i x)))
    (hw : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (w i x))) :
    ContMDiff IB 𝓘(𝕜, 𝕜) n
      (fun x ↦
        Matrix.det
          (fun i j : Fin (FiniteDimensional.finrank 𝕜 F) ↦
            (Classical.choose (Classical.decEq F) :
              F ≃L[𝕜] F)
              (Classical.choice (Classical.decEq _)))) := by
  sorry
