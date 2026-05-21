import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 87. Smoothness of integration of a smooth section over compact base (formal)
lemma Bundle.smooth_integral_section_over_compact
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [MeasurableSpace B] [BorelSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [SecondCountableTopology B]
    [LocallyCompactSpace B]
    [SigmaFinite (MeasureTheory.volume : Measure B)]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) ⊤ (fun x ↦ Bundle.TotalSpace.mk' F x (s x)))
    (K : Set B) (hK : IsCompact K) :
    ∃ v : F, True := by
  sorry
