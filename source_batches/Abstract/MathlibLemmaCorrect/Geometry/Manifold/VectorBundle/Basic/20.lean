import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 21. Compatibility of `contMDiffAt_section` for different trivializations
lemma Bundle.contMDiffAt_section_trivialization_indep
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    {s : ∀ x, E x} {x₀ : B}
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e]
      [MemTrivializationAtlas e']
    (hx : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffAt IB 𝓘(𝕜, F) n (fun x ↦ (e ⟨x, s x⟩).2) x₀ ↔
    ContMDiffAt IB 𝓘(𝕜, F) n (fun x ↦ (e' ⟨x, s x⟩).2) x₀ := by
  sorry
