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
lemma tangentCoordChange_equal_iff
    [IsManifold I 1 M]
    (x₁ y₁ x₂ y₂ : M) (z : M)
    (hz : z ∈ (extChartAt I x₁).source ∩ (extChartAt I y₁).source ∩
              (extChartAt I x₂).source ∩ (extChartAt I y₂).source) :
    tangentCoordChange I x₁ y₁ z =
      tangentCoordChange I x₂ y₂ z ↔
    (extChartAt I x₁).symm = (extChartAt I x₂).symm ∧
    (extChartAt I y₁) = (extChartAt I y₂) := by
  sorry
