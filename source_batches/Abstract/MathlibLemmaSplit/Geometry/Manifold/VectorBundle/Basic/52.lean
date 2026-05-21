import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 53. Continuity of the norm of a section in any C^0 vector bundle
lemma Bundle.continuous_section_norm
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    {s : ∀ x, E x}
    (hs : Continuous fun x ↦ Bundle.TotalSpace.mk' F x (s x)) :
    Continuous fun x ↦ ‖(s x : E x)‖ := by
  sorry
