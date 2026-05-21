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
lemma tangentCoordChange_continuousAt
    [IsManifold I 1 M]
    (x y z : M)
    (hz : z ∈ (extChartAt I x).source ∩ (extChartAt I y).source) :
    ContinuousAt (tangentCoordChange I x y) z := by
  have hcont :
      ContinuousOn (tangentCoordChange I x y)
        ((extChartAt I x).source ∩ (extChartAt I y).source) :=
    continuousOn_tangentCoordChange (I := I) x y
  have hopen :
      IsOpen ((extChartAt I x).source ∩ (extChartAt I y).source) :=
    (isOpen_extChartAt_source (I := I) x).inter (isOpen_extChartAt_source (I := I) y)
  have hnhds : ((extChartAt I x).source ∩ (extChartAt I y).source) ∈ nhds z :=
    hopen.mem_nhds hz
  exact (hcont.continuousWithinAt hz).continuousAt hnhds
