import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 6. Expressing a section via trivialization coordinates
lemma Trivialization.section_eq_of_coord
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (s : ∀ x, E x) {x : B} (hx : x ∈ e.baseSet) :
    (e ⟨x, s x⟩).2 =
      (trivializationAt F E x ⟨x, s x⟩).2 + (0 : F) := by
  sorry
