import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 8. Smoothness of fiberwise linear maps induced by coordinate change
lemma Trivialization.contMDiffOn_coordChange_clm_apply
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn IB 𝓘(𝕜, F) n
      (fun p : B × F ↦ e.coordChange e' p.1 p.2)
      ((e.baseSet ∩ e'.baseSet) ×ˢ (Set.univ : Set F)) := by
  sorry
