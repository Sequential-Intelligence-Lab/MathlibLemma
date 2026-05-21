import Mathlib


/-
All lemmas below are intentionally left with `sorry` proofs. They are meant
as candidates for future additions to mathlib, inspired by the file on
`ModelWithCorners` and `IsManifold`.
-/

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : Type*} [TopologicalSpace G]

open Set Filter Function Topology

/-- 58. `IsManifold` plus compactness implies finite atlas. -/
lemma IsManifold.finite_subatlas_of_compact
    (I : ModelWithCorners 𝕜 E H) (n : WithTop ℕ∞)
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I n M] [CompactSpace M] :
    ∃ A : Finset (OpenPartialHomeomorph M H),
      (↑A : Set (OpenPartialHomeomorph M H)) ⊆ atlas H M ∧
      (⋃ e ∈ A, e.source) = (univ : Set M) := by
  classical
  -- Index only by charts in the atlas
  let ι := {e : OpenPartialHomeomorph M H // e ∈ atlas H M}
  -- Define the open cover
  let U : ι → Set M := fun i => (i.1).source
  have hUopen : ∀ i : ι, IsOpen (U i) := by
    intro i
    -- `OpenPartialHomeomorph` has an open source
    simpa [U] using (i.1.open_source)
  -- Show that these opens cover `univ`
  have hcover : (univ : Set M) ⊆ ⋃ i : ι, U i := by
    intro x _
    -- Use the canonical chart at `x`
    have hx_mem : x ∈ (chartAt H x).source := by
      simpa using (mem_chart_source H x)
    have hx_atlas : chartAt H x ∈ atlas H M :=
      chart_mem_atlas H x
    -- Consider the corresponding index in `ι`
    refine mem_iUnion.2 ?_
    refine ⟨⟨chartAt H x, hx_atlas⟩, ?_⟩
    simpa [U]
  -- Apply compactness on `univ`
  have hcompact : IsCompact (univ : Set M) :=
    isCompact_univ
  obtain ⟨t, hsub⟩ :=
    hcompact.elim_finite_subcover U hUopen hcover
  -- `t : Finset ι` is a finite set of atlas elements (as subtypes).
  -- Map it to a finset of actual charts.
  let A : Finset (OpenPartialHomeomorph M H) :=
    t.image (fun i : ι => (i : OpenPartialHomeomorph M H))
  have hA_sub : (↑A : Set (OpenPartialHomeomorph M H)) ⊆ atlas H M := by
    intro e he
    -- `e ∈ A`
    have heA : e ∈ A := (Finset.mem_coe).1 he
    -- Unpack membership in the image
    rcases Finset.mem_image.1 heA with ⟨i, hi_t, rfl⟩
    -- `i` is a subtype, so `i.property` is exactly `i.1 ∈ atlas H M`
    exact i.property
  -- Show that the union of sources over `A` covers `univ`
  have hcoverA : (univ : Set M) ⊆ ⋃ e ∈ A, e.source := by
    intro x hx
    -- From `hsub`, we know `x` lies in the union over `t`
    have hx' : x ∈ ⋃ i ∈ t, U i := hsub hx
    -- Unpack the unions
    rcases mem_iUnion.1 hx' with ⟨i, hi⟩
    rcases mem_iUnion.1 hi with ⟨hi_t, hx_in⟩
    -- `i.1` is in `A` since `A` is the image of `t`
    have hiA : (i.1 : OpenPartialHomeomorph M H) ∈ A :=
      Finset.mem_image.mpr ⟨i, hi_t, rfl⟩
    -- Repackage membership into the union over `A`
    refine mem_iUnion.2 ?_
    refine ⟨i.1, ?_⟩
    refine mem_iUnion.2 ?_
    exact ⟨hiA, by simpa [U] using hx_in⟩
  -- Now we have `univ ⊆ ⋃ e ∈ A, e.source`; the other inclusion is trivial
  refine ⟨A, hA_sub, ?_⟩
  apply subset_antisymm
  · -- `(⋃ e ∈ A, e.source) ⊆ univ`
    intro x hx
    trivial
  · -- `univ ⊆ ⋃ e ∈ A, e.source`
    exact hcoverA