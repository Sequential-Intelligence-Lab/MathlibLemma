import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 34. Smoothness of trivial bundle equivalence with product manifold
lemma Bundle.Trivial.contMDiff_equivTotalSpaceProd
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (Etriv : B → Type*) [∀ x, TopologicalSpace (Etriv x)]
    [FiberBundle F Etriv]
    (htriv : ∀ x, Etriv x = F) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F (Bundle.Trivial B F) ↦
        (p.proj, p.2)) := by
  sorry
