import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 91. Smoothness of the canonical isomorphism between pullback of trivial bundle and trivial bundle
lemma Bundle.contMDiff_pullback_trivial_iso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : M → B) (hf : ContMDiff IM IB n f) :
    ContMDiff ((IM.prod 𝓘(𝕜, F))) (IM.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F (fun x : M ↦ F) ↦ p) := by
  sorry
