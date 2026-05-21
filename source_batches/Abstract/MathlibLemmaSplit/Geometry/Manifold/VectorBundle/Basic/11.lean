import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 12. Pullback of a smooth vector bundle along a smooth base map is smooth
lemma Bundle.pullback_contMDiffVectorBundle
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [TopologicalSpace M] [ChartedSpace HM M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f) :
    ContMDiffVectorBundle n F (fun x : M ↦ E (f x)) (IB.restrict (range f)) := by
  sorry
