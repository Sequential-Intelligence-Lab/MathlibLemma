import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 9. Smoothness of addition inside a trivialization
lemma Trivialization.contMDiffOn_add_coord
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F × F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        let x := p.1
        let v₁ := (e ⟨x, (p.2.1)⟩).2
        let v₂ := (e ⟨x, (p.2.2)⟩).2
        (x, v₁ + v₂))
      (e.baseSet ×ˢ (Set.univ : Set (F × F))) := by
  sorry
