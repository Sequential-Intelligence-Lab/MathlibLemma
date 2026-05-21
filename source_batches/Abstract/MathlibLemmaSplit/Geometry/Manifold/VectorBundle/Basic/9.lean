import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 10. Smoothness of scalar multiplication inside a trivialization
lemma Trivialization.contMDiffOn_smul_coord
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (𝓘(𝕜, 𝕜).prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        let a := p.1
        let v := (e ⟨(Classical.choice (Classical.decEq B)), p.2⟩).2
        ((Classical.choice (Classical.decEq B)), a • v))
      (Set.univ : Set (𝕜 × F)) := by
  sorry
