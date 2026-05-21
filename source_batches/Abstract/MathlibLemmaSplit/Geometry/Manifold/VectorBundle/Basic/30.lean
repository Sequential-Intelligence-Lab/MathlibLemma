import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 31. Local trivialization preserves smoothness of vertical curves
lemma Trivialization.contMDiff_curve_vertical_iff
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace M] [ChartedSpace HM M]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    {γ : M → TotalSpace F E} {x₀ : M}
    (hvert : ∀ x, (γ x).proj = (γ x₀).proj) :
    ContMDiffAt IM (IB.prod 𝓘(𝕜, F)) n γ x₀ ↔
    ContMDiffAt IM 𝓘(𝕜, F) n (fun x ↦ (e (γ x)).2) x₀ := by
  sorry
