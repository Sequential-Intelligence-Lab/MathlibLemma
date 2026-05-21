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
lemma coordChange_neg
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (v : E) :
    (tangentBundleCore I M).coordChange i j x (-v)
      = - (tangentBundleCore I M).coordChange i j x v := by
  -- `coordChange i j x` is a continuous linear map `E →L[𝕜] E`,
  -- so it preserves negation.
  simpa using
    (ContinuousLinearMap.map_neg ((tangentBundleCore I M).coordChange i j x) v)
