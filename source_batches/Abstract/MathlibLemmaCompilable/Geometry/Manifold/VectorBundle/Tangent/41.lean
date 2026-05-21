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

/-- Pointwise version: at a point of the tangent bundle. -/
lemma tangentMap_at_eq_mfderiv
    [IsManifold I 1 M] [IsManifold I' 1 M']
    {f : M → M'} (hf : ContMDiff I I' 1 f)
    (p : TangentBundle I M) :
    tangentMap I I' f p =
      ⟨f p.1, mfderiv I I' f p.1 p.2⟩ := by
  sorry

/-- Global version as a function on the tangent bundle. -/
lemma tangentMap_eq_mfderiv
    [IsManifold I 1 M] [IsManifold I' 1 M']
    {f : M → M'} (hf : ContMDiff I I' 1 f) :
    tangentMap I I' f =
      fun p : TangentBundle I M =>
        ⟨f p.1, mfderiv I I' f p.1 p.2⟩ := by
  sorry