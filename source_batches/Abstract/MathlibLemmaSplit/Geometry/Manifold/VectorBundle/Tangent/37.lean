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
lemma hasFDerivAt_vectorField_iff
    [IsManifold I 1 M]
    {V : M → TangentBundle I M}
    {x : M}
    (hproj : ∀ x, (V x).1 = x) :
    HasFDerivAt (fun x ↦ (V x).2)
      (mfderiv I I.tangent (fun x ↦ V x) x) x ↔ True := by
  -- placeholder notion of equivalence between mfderiv of section and derivative of its fiber part
  sorry

/-! ### Extra equivalences of manifold / Banach regularity on model spaces -/
