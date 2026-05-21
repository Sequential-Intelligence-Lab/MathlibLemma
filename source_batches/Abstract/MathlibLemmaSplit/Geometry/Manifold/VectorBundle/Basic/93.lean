import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 94. Smoothness of bundle chart composed with trivialization at base projection
lemma FiberBundle.contMDiffAt_chartAt_trivialization_proj
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace HB] [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) (ModelProd HB F) n
      (fun p ↦
        (chartAt (ModelProd HB F) x)
          ((trivializationAt F E p.proj) p)) x := by
  sorry
