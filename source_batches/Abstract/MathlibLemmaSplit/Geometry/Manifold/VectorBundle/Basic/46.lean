import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 47. Smoothness of local trivialization change in extChart coordinates
lemma Trivialization.contMDiffWithinAt_coordChange_extChart
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    {x : B} (hx : x ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffWithinAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦ ((extChartAt (IB.prod 𝓘(𝕜, F))
               (Bundle.TotalSpace.mk' F x (Classical.choice (Classical.decEq _)))) (e.toOpenPartialHomeomorph.symm p)))
      (e.target ∩ e'.target)
      (e ⟨x, Classical.choice (Classical.decEq _)⟩) := by
  sorry
