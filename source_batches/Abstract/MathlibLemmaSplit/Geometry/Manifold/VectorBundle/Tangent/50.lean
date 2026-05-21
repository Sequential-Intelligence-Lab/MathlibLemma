import Mathlib


variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {I : ModelWithCorners 𝕜 E H}
variable {I' : ModelWithCorners 𝕜 E' H'}
variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {M' : Type*} [TopologicalSpace M'] [ChartedSpace H' M']
variable {N : Type*} [TopologicalSpace N] [ChartedSpace H N]
variable {P : Type*} [TopologicalSpace P] [ChartedSpace H P]
variable {n : WithTop ℕ∞}

/-! ### Extra lemmas about `contDiffOn_fderiv_coord_change` and coordinate changes -/
lemma inTangentCoordinates_symm
    (f : N → M) (g : N → M') (ϕ : N → E →L[𝕜] E')
    (h : N → E' →L[𝕜] E)
    (hcomp : ∀ x, h x ∘L ϕ x = 1) :
    ∀ x₀ x,
      inTangentCoordinates I I' f g ϕ x₀ x ∘L
        inTangentCoordinates I' I g f h x₀ x =
          ContinuousLinearMap.id 𝕜 E := by
  sorry
