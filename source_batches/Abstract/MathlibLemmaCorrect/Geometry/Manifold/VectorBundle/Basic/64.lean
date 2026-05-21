import Mathlib


variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff
-- 65. Stability of `ContMDiffVectorBundle` under finite products
lemma Bundle.contMDiffVectorBundle_pi
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    (ι : Type*) [Fintype ι]
    (F : ι → Type*) [∀ i, NormedAddCommGroup (F i)] [∀ i, NormedSpace 𝕜 (F i)]
    (E : ι → B → Type*) [∀ i x, TopologicalSpace ((E i) x)]
    [∀ i, TopologicalSpace (TotalSpace (F i) (E i))]
    [∀ i, FiberBundle (F i) (E i)]
    [∀ i, VectorBundle 𝕜 (F i) (E i)]
    [∀ i, ContMDiffVectorBundle n (F i) (E i) IB] :
    ContMDiffVectorBundle n (∀ i, F i) (fun x : B ↦ ∀ i, (E i) x) IB := by
  sorry
