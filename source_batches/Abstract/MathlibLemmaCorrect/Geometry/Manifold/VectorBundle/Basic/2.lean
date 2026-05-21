import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 3. Bundle version of `contMDiff_iff_contMDiffAt` for sections
lemma Bundle.contMDiff_section_iff
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace HB] [TopologicalSpace B] [ChartedSpace HB B]
    [FiberBundle F E]
    {s : ∀ x, E x} :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) ↔
      ∀ x, ContMDiffAt IB (IB.prod 𝓘(𝕜, F)) n (fun y ↦ Bundle.TotalSpace.mk' F y (s y)) x := by
  sorry
