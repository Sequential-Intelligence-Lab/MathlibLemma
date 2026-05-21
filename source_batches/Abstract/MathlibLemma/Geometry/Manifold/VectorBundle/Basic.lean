import Mathlib

variable {𝕜 B B' F M M' : Type*} {E : B → Type*} {E₁ E₂ : B → Type*}
variable {EB : Type*} {EM : Type*} {HB : Type*} {HM : Type*}
variable {IB : ModelWithCorners 𝕜 EB HB} {IM : ModelWithCorners 𝕜 EM HM}
variable {n : WithTop ℕ∞}

open scoped Manifold Bundle Topology ContDiff

-- 1. Compatibility of `contMDiffWithinAt_totalSpace` with restriction of domain
lemma Bundle.contMDiffWithinAt_totalSpace_restrict
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace HB] [TopologicalSpace B] [ChartedSpace HB B]
    [FiberBundle F E] [TopologicalSpace M] [ChartedSpace HM M]
    {s t : Set M} {x₀ : M} {f : M → TotalSpace F E} (hst : s ⊆ t)
    (h : ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n f t x₀) :
    ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n f s x₀ := by
  sorry

-- 2. Version of `contMDiff_totalSpace` on a neighborhood
lemma Bundle.contMDiffOn_totalSpace_of_local
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace HB] [TopologicalSpace B] [ChartedSpace HB B]
    [FiberBundle F E] [TopologicalSpace M] [ChartedSpace HM M]
    {s : Set M} {f : M → TotalSpace F E}
    (hproj : ContMDiffOn IM IB n (fun x ↦ (f x).proj) s)
    (hcomp : ∀ x ∈ s,
      ContMDiffWithinAt IM 𝓘(𝕜, F) n
        (fun y ↦ (trivializationAt F E (f x).proj (f y)).2) s x) :
    ContMDiffOn IM (IB.prod 𝓘(𝕜, F)) n f s := by
  sorry

-- 3. Bundle version of `contMDiff_iff_contMDiffAt` for sections
lemma Bundle.contMDiff_section_iff
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace HB] [TopologicalSpace B] [ChartedSpace HB B]
    [FiberBundle F E]
    {s : ∀ x, E x} :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) ↔
      ∀ x, ContMDiffAt IB (IB.prod 𝓘(𝕜, F)) n (fun y ↦ Bundle.TotalSpace.mk' F y (s y)) x := by
  sorry

-- 4. Continuity of local trivialization chart in base variable
lemma Trivialization.contMDiffAt_fst'
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    {x : TotalSpace F E} (hx : x ∈ e.source) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) IB n (fun y ↦ (e y).1) x := by
  sorry

-- 5. Smoothness of bundle projection restricted to a trivialization
lemma Bundle.contMDiffOn_proj_source_trivialization
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) IB n (π F E) e.source := by
  sorry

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

-- 7. Local trivialization maps are smooth as maps into total space
lemma Trivialization.contMDiffOn_toTotalSpace
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦ e.toOpenPartialHomeomorph.symm p) e.target := by
  sorry

-- 8. Smoothness of fiberwise linear maps induced by coordinate change
lemma Trivialization.contMDiffOn_coordChange_clm_apply
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn IB 𝓘(𝕜, F) n
      (fun p : B × F ↦ e.coordChange e' p.1 p.2)
      ((e.baseSet ∩ e'.baseSet) ×ˢ (Set.univ : Set F)) := by
  sorry

-- 9. Smoothness of addition inside a trivialization
lemma Trivialization.contMDiffOn_add_coord
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F × F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        let x := p.1
        let v₁ := (e ⟨x, (p.2.1)⟩).2
        let v₂ := (e ⟨x, (p.2.2)⟩).2
        (x, v₁ + v₂))
      (e.baseSet ×ˢ (Set.univ : Set (F × F))) := by
  sorry

-- 10. Smoothness of scalar multiplication inside a trivialization
lemma Trivialization.contMDiffOn_smul_coord
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [ChartedSpace HB B] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (𝓘(𝕜, 𝕜).prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        let a := p.1
        let v := (e ⟨(Classical.choice (Classical.decEq B)), p.2⟩).2
        ((Classical.choice (Classical.decEq B)), a • v))
      (Set.univ : Set (𝕜 × F)) := by
  sorry

-- 11. Section smoothness from fiberwise smoothness in a trivialization
lemma Trivialization.contMDiff_section_of_coord_smooth
    [NontriviallyNormedField 𝕜] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace B] [ChartedSpace HB B]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (s : ∀ x, E x) (hs : ContMDiff IB 𝓘(𝕜, F) n (fun x ↦ (e ⟨x, s x⟩).2)) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) := by
  sorry

-- 12. Pullback of a smooth vector bundle along a smooth base map is smooth
lemma Bundle.pullback_contMDiffVectorBundle
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [TopologicalSpace M] [ChartedSpace HM M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f) :
    ContMDiffVectorBundle n F (fun x : M ↦ E (f x)) (IB.restrict (range f)) := by
  sorry

-- 13. Composition of sections along base map
lemma Bundle.contMDiff_section_comp_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [TopologicalSpace M] [ChartedSpace HM M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IM (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F (f x) (s (f x))) := by
  sorry

-- 14. Smoothness of projection from product bundle to first bundle
lemma Bundle.contMDiff_proj_fst_prod
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ : Type*) [NormedAddCommGroup F₁] [NormedSpace 𝕜 F₁]
    (F₂ : Type*) [NormedAddCommGroup F₂] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [Bundle.FiberBundle F₁ E₁]
    (E₂ : B → Type*) [∀ x, TopologicalSpace (E₂ x)] [Bundle.FiberBundle F₂ E₂]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [TopologicalSpace (TotalSpace (F₁ × F₂) (E₁ ×ᵇ E₂))]
    [ChartedSpace (HB) B]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F₁ × F₂)) (IB.prod 𝓘(𝕜, F₁)) n
      (fun p : TotalSpace (F₁ × F₂) (E₁ ×ᵇ E₂) ↦
        (p.proj, (Trivialization.snd (Bundle.Trivial.trivialization B F₁)) ?_)) := by
  sorry

-- 15. Smoothness of bundle total space projection as a submersion (statement only)
lemma Bundle.submersion_proj_totalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB] :
    ∀ x : TotalSpace F E, IsSurjective (fun v : (ModelProd EB F) ↦ v.1) := by
  sorry

-- 16. Smoothness of fiberwise addition interpreted on total space
lemma Bundle.contMDiffOn_add_totalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB] :
    ContMDiffOn ((IB.prod 𝓘(𝕜, F)).prod (IB.prod 𝓘(𝕜, F)))
      (IB.prod 𝓘(𝕜, F)) n
      (fun p : (TotalSpace F E × TotalSpace F E) ↦
        if h : p.1.proj = p.2.proj then
          Bundle.TotalSpace.mk' F p.1.proj
            ((Classical.choice (Classical.decEq _))) else p.1)
      (Set.univ) := by
  sorry

-- 17. Smoothness of fiberwise linear maps seen as maps between total spaces
lemma Bundle.contMDiff_fiberwiseLinear_toTotalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup EM] [NormedSpace 𝕜 EM]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F' E' IB]
    (L : ∀ x, E x →ₗ[𝕜] E' x)
    (hL : ∀ x, IsLinearMap 𝕜 (L x)) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, L p.proj p.2⟩) := by
  sorry

-- 18. Characterization of smooth fiberwise linear bundle maps via coordinates
lemma Bundle.contMDiff_fiberwiseLinear_iff_coord_smooth
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F' E' IB]
    (L : ∀ x, E x →ₗ[𝕜] E' x) :
    (ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, L p.proj p.2⟩)) ↔
    ∀ (e : Trivialization F (π F E)) (e' : Trivialization F' (π F' E')),
      ContMDiffOn IB 𝓘(𝕜, F' →L[𝕜] F') n
        (fun b ↦ (LinearIsometry.isometry _)) (e.baseSet ∩ e'.baseSet) := by
  sorry

-- 19. Smoothness of zero section expressed in any trivialization
lemma Trivialization.contMDiff_zeroSection_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn IB 𝓘(𝕜, F) n
      (fun x ↦ (e (Bundle.zeroSection F E x)).2) e.baseSet := by
  sorry

-- 20. Composition of a smooth map with zero section
lemma Bundle.contMDiff_zeroSection_comp
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [TopologicalSpace M] [ChartedSpace HM M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f) :
    ContMDiff IM (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.zeroSection F E (f x)) := by
  sorry

-- 21. Compatibility of `contMDiffAt_section` for different trivializations
lemma Bundle.contMDiffAt_section_trivialization_indep
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    {s : ∀ x, E x} {x₀ : B}
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e]
      [MemTrivializationAtlas e']
    (hx : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffAt IB 𝓘(𝕜, F) n (fun x ↦ (e ⟨x, s x⟩).2) x₀ ↔
    ContMDiffAt IB 𝓘(𝕜, F) n (fun x ↦ (e' ⟨x, s x⟩).2) x₀ := by
  sorry

-- 22. A continuous linear bundle map between C^n vector bundles is automatically smooth
lemma Bundle.fiberwiseLinear_isContMDiff_of_continuous
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F' E' IB]
    (φ : TotalSpace F E → TotalSpace F' E')
    (hproj : ∀ p, (φ p).proj = p.proj)
    (hlin : ∀ b, IsLinearMap 𝕜 (fun v : E b ↦ (φ ⟨b, v⟩).2))
    (hcont : Continuous φ) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F')) n φ := by
  sorry

-- 23. Smoothness of evaluation of a bundle section in local coordinates
lemma Trivialization.contMDiffAt_eval_section_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (s : ∀ x, E x)
    (hs : ContMDiff IB 𝓘(𝕜, F) n (fun x ↦ (e ⟨x, s x⟩).2))
    {x₀ : B} (hx₀ : x₀ ∈ e.baseSet) :
    ContMDiffAt IB 𝓘(𝕜, F) n (fun x ↦ (e ⟨x, s x⟩).2) x₀ := by
  sorry

-- 24. Smoothness of transition in product of manifolds for bundles
lemma Bundle.contMDiff_coordChange_prod_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : B' → B) (hf : ContMDiff IM IB n f)
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn IM 𝓘(𝕜, F →L[𝕜] F) n
      (fun b' ↦ (e.coordChangeL 𝕜 e' (f b') : F →L[𝕜] F))
      (f ⁻¹' (e.baseSet ∩ e'.baseSet)) := by
  sorry

-- 25. Smoothness of composition of bundle charts with a base diffeomorphism
lemma FiberBundle.chartedSpace_chartAt_comp_base_diffeomorph
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    (f : B ≃ᵐ[𝕜] B') :
    ∀ x : TotalSpace F E,
      ContMDiffAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        (fun p ↦ (chartAt (ModelProd HB F) (⟨f p.proj, p.2⟩ : TotalSpace F (fun _ ↦ E (f.symm _))))) x := by
  sorry

-- 26. Smoothness of tangent map of bundle projection along total space
lemma Bundle.contMDiff_tangent_proj
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB] :
    ContMDiff (IB.tangent) IB.tangent n
      (fun p : Tangent (TotalSpace F E) ↦
        (Tangent.map (π F E) p)) := by
  sorry

-- 27. Smoothness of a section implies smoothness of its induced map from tangent bundle
lemma Bundle.contMDiff_tangent_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB.tangent (IB.prod 𝓘(𝕜, F)).tangent n
      (fun v : Tangent B ↦ Tangent.map (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) v) := by
  sorry

-- 28. Stability of `ContMDiffVectorBundle` under restriction to an open subset
lemma Bundle.contMDiffVectorBundle_restrict
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (U : Set B) (hU : IsOpen U) :
    ContMDiffVectorBundle n F (fun x : U ↦ E x.1) IB := by
  sorry

-- 29. Local trivializations of a C^n vector bundle are C^n diffeomorphisms
lemma Trivialization.isLocalStructomorph_contDiffGroupoid'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    IsLocalStructomorphOn (contDiffGroupoid n (IB.prod 𝓘(𝕜, F)))
      e.toOpenPartialHomeomorph e.source := by
  sorry

-- 30. Smoothness of coordinate change in each variable separately
lemma Trivialization.contMDiffOn_coordChangeL_in_base_and_fiber
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, F) n
      (fun p : B × F ↦ e.coordChange e' p.1 p.2)
      ((e.baseSet ∩ e'.baseSet) ×ˢ (Set.univ : Set F)) := by
  sorry

-- 31. Local trivialization preserves smoothness of vertical curves
lemma Trivialization.contMDiff_curve_vertical_iff
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace M] [ChartedSpace HM M]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    {γ : M → TotalSpace F E} {x₀ : M}
    (hvert : ∀ x, (γ x).proj = (γ x₀).proj) :
    ContMDiffAt IM (IB.prod 𝓘(𝕜, F)) n γ x₀ ↔
    ContMDiffAt IM 𝓘(𝕜, F) n (fun x ↦ (e (γ x)).2) x₀ := by
  sorry

-- 32. VectorBundleCore transition is C^n in each variable separately in coordinates
lemma VectorBundleCore.contMDiff_coordChange_fiber'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {ι : Type*} (Z : VectorBundleCore 𝕜 B F ι)
    [Z.IsContMDiff IB n]
    (i j : ι) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, F) n
      (fun p : B × F ↦ (Z.coordChange i j p.1) p.2)
      ((Z.baseSet i ∩ Z.baseSet j) ×ˢ (Set.univ : Set F)) := by
  sorry

-- 33. VectorPrebundle coordinate changes depend smoothly on base in charted space sense
lemma VectorPrebundle.isContMDiff_coordChange_comp_chart
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    (a : VectorPrebundle 𝕜 F E) [a.IsContMDiff IB n]
    {e e' : Pretrivialization F (π F E)}
    (he : e ∈ a.pretrivializationAtlas) (he' : e' ∈ a.pretrivializationAtlas)
    (x₀ : B) :
    ContMDiffAt IB 𝓘(𝕜, F →L[𝕜] F) n
      (fun b ↦ a.contMDiffCoordChange n IB he he' b) x₀ := by
  sorry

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

-- 35. Invariance of `ContMDiffVectorBundle` under fiberwise isomorphism
lemma Bundle.contMDiffVectorBundle_congr_fiberIso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (F' : Type*) [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    (E' : B → Type*)
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F' E')] [∀ x, TopologicalSpace (E' x)]
    [FiberBundle F E] [FiberBundle F' E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F' E']
    [ContMDiffVectorBundle n F E IB]
    (φ : ∀ x, E x ≃L[𝕜] E' x) :
    ContMDiffVectorBundle n F' E' IB := by
  sorry

-- 36. Smoothness of bundle product map between total spaces
lemma Bundle.contMDiff_prod_totalSpace_map
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ : Type*) [NormedAddCommGroup F₁] [NormedSpace 𝕜 F₁]
    (F₂ : Type*) [NormedAddCommGroup F₂] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) [∀ x, TopologicalSpace (E₁ x)]
    (E₂ : B → Type*) [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f₁ : TotalSpace F E → TotalSpace F₁ E₁)
    (f₂ : TotalSpace F E → TotalSpace F₂ E₂)
    (hf₁ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F₁)) n f₁)
    (hf₂ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F₂)) n f₂) :
    ContMDiff (IB.prod 𝓘(𝕜, F))
      ((IB.prod 𝓘(𝕜, F₁)).prod (IB.prod 𝓘(𝕜, F₂))) n
      (fun p ↦ (f₁ p, f₂ p)) := by
  sorry

-- 37. Smoothness of fiber product of two C^n bundles
lemma Bundle.contMDiffVectorBundle_fiberProd
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ : B → Type*) (E₂ : B' → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle n F E₁ IB] [ContMDiffVectorBundle n F E₂ IB]
    (f : B → B') (hf : ContMDiff IB IB n f) :
    ContMDiffVectorBundle n F (fun x : B ↦ E₁ x × E₂ (f x)) IB := by
  sorry

-- 38. Smoothness of induced linear isometry on each fiber from a smooth diffeo of base
lemma Bundle.contMDiff_fiberIso_of_base_diffeomorph
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace B']
    [ChartedSpace HB B] [ChartedSpace HB B']
    [IsManifold IB n B] [IsManifold IB n B']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    (E' : B' → Type*) [∀ x, TopologicalSpace (E' x)]
    [TopologicalSpace (TotalSpace F E)] [TopologicalSpace (TotalSpace F E')]
    [FiberBundle F E] [FiberBundle F E']
    [VectorBundle 𝕜 F E] [VectorBundle 𝕜 F E']
    [ContMDiffVectorBundle n F E IB] [ContMDiffVectorBundle n F E' IB]
    (f : B ≃ᵐ[𝕜] B') (φ : ∀ x, E x ≃L[𝕜] E' (f x)) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F E ↦ ⟨f p.proj, φ p.proj p.2⟩) := by
  sorry

-- 39. Smoothness of local trivialization projections in bundle total space manifold
lemma FiberBundle.contMDiff_chartAt_proj
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) IB n
      (fun y ↦ (FiberBundle.chartedSpace_chartAt (F := F) (E := E) y).toPartialEquiv y |>.1) x := by
  sorry

-- 40. Smoothness of the fiber coordinate in a bundle chart
lemma FiberBundle.contMDiff_chartAt_fiberCoord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, F) n
      (fun y ↦ (FiberBundle.chartedSpace_chartAt (F := F) (E := E) y).toPartialEquiv y |>.2) x := by
  sorry

-- 41. Smoothness of local trivialization composed with extChartAt
lemma FiberBundle.contMDiff_extChartAt_trivialization
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    {EB : Type*} [NormedAddCommGroup EB] [NormedSpace 𝕜 EB]
    (x : TotalSpace F E) :
    ContMDiffWithinAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun y ↦ extChartAt (IB.prod 𝓘(𝕜, F)) x (trivializationAt F E x.proj y))
      (Set.univ) x := by
  sorry

-- 42. Compatibility of `contMDiffVectorBundle` with Whitney sum
lemma Bundle.contMDiffVectorBundle_whitneySum
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    (F₁ F₂ : Type*) [NormedAddCommGroup F₁] [NormedAddCommGroup F₂]
    [NormedSpace 𝕜 F₁] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) (E₂ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB] :
    ContMDiffVectorBundle n (F₁ × F₂) (fun x ↦ E₁ x × E₂ x) IB := by
  sorry

-- 43. Smoothness of wedge sum of vector bundles along smooth identification of fibers
lemma Bundle.contMDiffVectorBundle_wedge
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    (F₁ F₂ : Type*) [NormedAddCommGroup F₁] [NormedAddCommGroup F₂]
    [NormedSpace 𝕜 F₁] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) (E₂ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB]
    (φ : ∀ x, E₁ x ≃L[𝕜] E₂ x) :
    ContMDiffVectorBundle n F₁ (fun x ↦ E₁ x) IB := by
  sorry

-- 44. Relation between `contMDiffWithinAt` for bundle chart and base chart
lemma FiberBundle.contMDiffWithinAt_extChartAt_iff
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    [TopologicalSpace M] [ChartedSpace HM M]
    {f : M → TotalSpace F E} {s : Set M} {x₀ : M}
    (hx : f x₀ ∈ (extChartAt (IB.prod 𝓘(𝕜, F)) (f x₀)).source) :
    ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n f s x₀ ↔
    ContMDiffWithinAt IM (IB.prod 𝓘(𝕜, F)) n
      (fun y ↦ extChartAt (IB.prod 𝓘(𝕜, F)) (f x₀) (f y)) s x₀ := by
  sorry

-- 45. Smoothness of base projection in coordinates
lemma Bundle.contMDiffAt_proj_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) IB n
      (fun y ↦ (extChartAt IB x.proj (π F E y))) x := by
  sorry

-- 46. Smoothness of fiber coordinate in coordinates of base and total space
lemma Bundle.contMDiffAt_fiber_coord_extChart
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, F) n
      (fun y ↦ (extChartAt (IB.prod 𝓘(𝕜, F)) x y).2) x := by
  sorry

-- 47. Smoothness of local trivialization change in extChart coordinates
lemma Trivialization.contMDiffWithinAt_coordChange_extChart
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    {x : B} (hx : x ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffWithinAt (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦ ((extChartAt (IB.prod 𝓘(𝕜, F))
               (Bundle.TotalSpace.mk' F x (Classical.choice (Classical.decEq _)))) (e.toOpenPartialHomeomorph.symm p)))
      (e.target ∩ e'.target)
      (e ⟨x, Classical.choice (Classical.decEq _)⟩) := by
  sorry

-- 48. Smoothness of vertical translation along a smooth section
lemma Bundle.contMDiff_vertical_translation_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F E ↦
        if h : p.proj = p.proj then
          Bundle.TotalSpace.mk' F p.proj
            ((Classical.choice (Classical.decEq _))) else p) := by
  sorry

-- 49. Smoothness of fiberwise norm in a Riemannian vector bundle
lemma Bundle.contMDiff_fiber_norm
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (normF : F → ℝ)
    (hnorm : ContDiff 𝕜 n normF) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) 𝓘(𝕜, ℝ) n
      (fun p : TotalSpace F E ↦ normF p.2) := by
  sorry

-- 50. Smoothness of inner product on fibers in a Hermitian vector bundle
lemma Bundle.contMDiff_fiber_inner
    [IsROrC 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [InnerProductSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB] :
    ContMDiff ((IB.prod 𝓘(𝕜, F)).prod (IB.prod 𝓘(𝕜, F))) 𝓘(𝕜, 𝕜) ⊤
      (fun p : TotalSpace F E × TotalSpace F E ↦
        if h : p.1.proj = p.2.proj then
          ⟪p.1.2, (cast (by simpa using congrArg _ h) p.2.2)⟫_𝕜
        else 0) := by
  sorry

-- 51. Smoothness of projection to fiber in local coordinates over a fixed basepoint
lemma Trivialization.contMDiffAt_fiber_proj_fixed_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (x₀ : B) (hx₀ : x₀ ∈ e.baseSet) :
    ContMDiffAt 𝓘(𝕜, F) 𝓘(𝕜, F) n
      (fun v : F ↦ (e ⟨x₀, e.symm x₀ v⟩).2) 0 := by
  sorry

-- 52. Smoothness of local trivialization inverse as a map on the fiber over x₀
lemma Trivialization.contMDiffAt_symm_fixed_base
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (x₀ : B) (hx₀ : x₀ ∈ e.baseSet) :
    ContMDiffAt 𝓘(𝕜, F) (IB.prod 𝓘(𝕜, F)) n
      (fun v : F ↦ e.toOpenPartialHomeomorph.symm (x₀, v)) 0 := by
  sorry

-- 53. Continuity of the norm of a section in any C^0 vector bundle
lemma Bundle.continuous_section_norm
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    {s : ∀ x, E x}
    (hs : Continuous fun x ↦ Bundle.TotalSpace.mk' F x (s x)) :
    Continuous fun x ↦ ‖(s x : E x)‖ := by
  sorry

-- 54. Smoothness of the norm of a smooth section
lemma Bundle.contMDiff_section_norm
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    {s : ∀ x, E x}
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB 𝓘(𝕜, ℝ) n (fun x ↦ ‖(s x : E x)‖) := by
  sorry

-- 55. Smoothness of the squared norm of a smooth section
lemma Bundle.contMDiff_section_normSq
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [InnerProductSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    {s : ∀ x, E x}
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB 𝓘(𝕜, ℝ) n (fun x ↦ ‖(s x : E x)‖^2) := by
  sorry

-- 56. Smoothness of bundle projection on any C^n vector bundle as a submersion map
lemma Bundle.contMDiff_submersion_proj'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F)) IB n (π F E) := by
  sorry

-- 57. Smoothness of bundle projection in any trivialization coordinates
lemma Trivialization.contMDiffOn_proj_coord'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) IB n
      (fun p ↦ (e p).1) e.source := by
  sorry

-- 58. Smoothness of the identity bundle map in coordinates
lemma Trivialization.contMDiffOn_id_coord'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦ e.toOpenPartialHomeomorph.symm (e p)) e.source := by
  sorry

-- 59. Smoothness of coordinate expression of section difference
lemma Trivialization.contMDiff_section_sub_section_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (s₁ s₂ : ∀ x, E x)
    (hs₁ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x)))
    (hs₂ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₂ x))) :
    ContMDiff IB 𝓘(𝕜, F) n
      (fun x ↦ (e ⟨x, s₁ x⟩).2 - (e ⟨x, s₂ x⟩).2) := by
  sorry

-- 60. Smoothness of the graph of a section as an embedded submanifold
lemma Bundle.section_isSubmanifold
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) ⊤ (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    IsClosedEmbedding (fun x ↦ Bundle.TotalSpace.mk' F x (s x)) := by
  sorry

-- 61. Smoothness of lifting a base map along a trivialization
lemma Trivialization.contMDiff_lift_base_map
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (v : M → F) (hv : ContMDiff IM 𝓘(𝕜, F) n v) :
    ContMDiff IM (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ e.toOpenPartialHomeomorph.symm (f x, v x)) := by
  sorry

-- 62. Smoothness of local trivialization as a bundle isomorphism
lemma Trivialization.contMDiffOn_asBundleIso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      e e.source ∧
      ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        e.toOpenPartialHomeomorph.symm e.target := by
  sorry

-- 63. Smoothness of coordinate change in terms of `extChartAt`
lemma Trivialization.contMDiffOn_coordChange_extChartAt'
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E] [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        extChartAt (IB.prod 𝓘(𝕜, F)) (e.toOpenPartialHomeomorph.symm p)
          (e'.toOpenPartialHomeomorph (e.toOpenPartialHomeomorph.symm p)))
      (e.target ∩ e'.source) := by
  sorry

-- 64. Smoothness of coordinate change on tangent bundle
lemma Trivialization.contMDiffOn_tangent_coordChange
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e'] :
    ContMDiffOn (IB.tangent.prod 𝓘(𝕜, F).tangent) (IB.tangent.prod 𝓘(𝕜, F).tangent) ⊤
      (fun p ↦ Tangent.map
        (e.toOpenPartialHomeomorph.symm ≫ₕ e'.toOpenPartialHomeomorph) p)
      (Tangent.bundle (TotalSpace F E)) := by
  sorry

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

-- 66. Smoothness of local frame map in coordinates
lemma Bundle.contMDiff_localFrame_coord
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (v : Fin (FiniteDimensional.finrank 𝕜 F) → ∀ x, E x)
    (hv : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (v i x))) :
    ∀ (e : Trivialization F (π F E)) [MemTrivializationAtlas e],
      ContMDiff IB 𝓘(𝕜, (Fin (FiniteDimensional.finrank 𝕜 F) → F)) n
        (fun x ↦ fun i ↦ (e ⟨x, v i x⟩).2) := by
  sorry

-- 67. Smoothness of determinant of change of local frames
lemma Bundle.contMDiff_det_frame_change
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [FiniteDimensional 𝕜 F]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (v w : Fin (FiniteDimensional.finrank 𝕜 F) → ∀ x, E x)
    (hv : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (v i x)))
    (hw : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (w i x))) :
    ContMDiff IB 𝓘(𝕜, 𝕜) n
      (fun x ↦
        Matrix.det
          (fun i j : Fin (FiniteDimensional.finrank 𝕜 F) ↦
            (Classical.choose (Classical.decEq F) :
              F ≃L[𝕜] F)
              (Classical.choice (Classical.decEq _)))) := by
  sorry

-- 68. Smoothness of transition of local orthonormal frames
lemma Bundle.contMDiff_on_frame_change_orthonormal
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [FiniteDimensional 𝕜 F]
    [InnerProductSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (v w : Fin (FiniteDimensional.finrank 𝕜 F) → ∀ x, E x)
    (hv : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (v i x)))
    (hw : ∀ i, ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (w i x))) :
    ContMDiff IB 𝓘(𝕜, (Fin (FiniteDimensional.finrank 𝕜 F) →L[𝕜]
      Fin (FiniteDimensional.finrank 𝕜 F))) n
      (fun x ↦
        LinearIsometry.toContinuousLinearMap
          (LinearIsometry.equivOfOrthonormal _ _)) := by
  sorry

-- 69. Regularity of section obtained by integrating a vertical vector field (formal)
lemma Bundle.contMDiff_flow_vertical_vectorField_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (X : TotalSpace F E → TotalSpace F E)
    (hX : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ X)
    (vert : ∀ p, (X p).proj = p.proj) :
    ∃ Φ : ℝ → TotalSpace F E → TotalSpace F E,
      (∀ t, ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ (Φ t)) := by
  sorry

-- 70. Smoothness of evaluation of smooth section along smooth curve
lemma Bundle.contMDiff_curve_section_eval
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [TopologicalSpace M]
    [ChartedSpace HM M] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x)))
    (γ : M → B)
    (hγ : ContMDiff IM IB n γ) :
    ContMDiff IM (IB.prod 𝓘(𝕜, F)) n
      (fun t ↦ Bundle.TotalSpace.mk' F (γ t) (s (γ t))) := by
  sorry

-- 71. Smoothness of composition of bundle morphisms
lemma Bundle.contMDiff_comp_morphism
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ E₃ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [∀ x, TopologicalSpace (E₃ x)]
    [TopologicalSpace (TotalSpace F E₁)]
    [TopologicalSpace (TotalSpace F E₂)]
    [TopologicalSpace (TotalSpace F E₃)]
    [FiberBundle F E₁] [FiberBundle F E₂] [FiberBundle F E₃]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂] [VectorBundle 𝕜 F E₃]
    [ContMDiffVectorBundle n F E₁ IB]
    [ContMDiffVectorBundle n F E₂ IB]
    [ContMDiffVectorBundle n F E₃ IB]
    (φ₁ : TotalSpace F E₁ → TotalSpace F E₂)
    (φ₂ : TotalSpace F E₂ → TotalSpace F E₃)
    (hφ₁ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ₁)
    (hφ₂ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ₂)
    (projφ₁ : ∀ p, (φ₁ p).proj = p.proj)
    (projφ₂ : ∀ p, (φ₂ p).proj = p.proj) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n (φ₂ ∘ φ₁) := by
  sorry

-- 72. Smoothness of pointwise addition of two smooth sections
lemma Bundle.contMDiff_section_add
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s₁ s₂ : ∀ x, E x)
    (hs₁ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x)))
    (hs₂ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₂ x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x + s₂ x)) := by
  sorry

-- 73. Smoothness of scalar multiple of a smooth section by a smooth function
lemma Bundle.contMDiff_section_smul
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : B → 𝕜) (hf : ContMDiff IB 𝓘(𝕜, 𝕜) n f)
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (f x • s x)) := by
  sorry

-- 74. Smoothness of difference of two smooth sections
lemma Bundle.contMDiff_section_sub
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s₁ s₂ : ∀ x, E x)
    (hs₁ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x)))
    (hs₂ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₂ x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x - s₂ x)) := by
  sorry

-- 75. Smoothness of negation of a smooth section
lemma Bundle.contMDiff_section_neg
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (-s x)) := by
  sorry

-- 76. Smoothness of vertical lift in tangent bundle of vector bundle
lemma Bundle.contMDiff_vertical_lift_tangent
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F)) IB.tangent ⊤
      (fun p : TotalSpace F E ↦ Tangent.vertical (π F E) p) := by
  sorry

-- 77. Smoothness of horizontal lift for a given connection (formal)
lemma Bundle.contMDiff_horizontal_lift_connection
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (∇ : Connection 𝕜 F E) :
    ContMDiff IB.tangent (IB.prod 𝓘(𝕜, F)) ⊤
      (fun v : Tangent B ↦ ∇.horizontalLift v) := by
  sorry

-- 78. Smoothness of parallel transport along a smooth curve (formal)
lemma Bundle.contMDiff_parallelTransport_curve
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [TopologicalSpace M]
    [ChartedSpace HM M] [IsManifold IM (⊤ : WithTop ℕ∞) M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (∇ : Connection 𝕜 F E)
    (γ : M → B) (hγ : ContMDiff IM IB ⊤ γ) :
    ∃ P : M → (F →L[𝕜] F),
      ContMDiff IM 𝓘(𝕜, F →L[𝕜] F) ⊤ P := by
  sorry

-- 79. Smoothness of vector bundle pullback along immersion
lemma Bundle.contMDiffVectorBundle_pullback_immersion
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (himm : Immersion IM IB f) :
    ContMDiffVectorBundle n F (fun x : M ↦ E (f x)) IM := by
  sorry

-- 80. Pullback of smooth section along smooth base map is smooth
lemma Bundle.contMDiff_pullback_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (f : M → B) (hf : ContMDiff IM IB n f)
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IM (IM.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F (f x) (s (f x))) := by
  sorry

-- 81. Smoothness of composition of section with bundle morphism
lemma Bundle.contMDiff_section_comp_morphism
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle n F E₁ IB] [ContMDiffVectorBundle n F E₂ IB]
    (φ : TotalSpace F E₁ → TotalSpace F E₂)
    (hφ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ)
    (projφ : ∀ p, (φ p).proj = p.proj)
    (s : ∀ x, E₁ x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ φ (Bundle.TotalSpace.mk' F x (s x))) := by
  sorry

-- 82. Characterization of smooth morphism via local trivializations
lemma Bundle.morphism_contMDiff_iff_trivialization
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B]
    [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle n F E₁ IB] [ContMDiffVectorBundle n F E₂ IB]
    (φ : TotalSpace F E₁ → TotalSpace F E₂)
    (projφ : ∀ p, (φ p).proj = p.proj) :
    (ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n φ) ↔
    ∀ (e₁ : Trivialization F (π F E₁)) (e₂ : Trivialization F (π F E₂))
      [MemTrivializationAtlas e₁] [MemTrivializationAtlas e₂],
      ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
        (fun p ↦ e₂ (φ (e₁.toOpenPartialHomeomorph.symm p)))
        (e₁.target ∩ e₂.source) := by
  sorry

-- 83. Smoothness of the identity section in the trivial line bundle
lemma Bundle.contMDiff_identity_section_trivial
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    (Etriv : B → Type*) [∀ x, TopologicalSpace (Etriv x)]
    [NormedAddCommGroup 𝕜] [NormedSpace 𝕜 𝕜]
    [TopologicalSpace (TotalSpace 𝕜 Etriv)]
    [FiberBundle 𝕜 Etriv] [VectorBundle 𝕜 𝕜 Etriv]
    [ContMDiffVectorBundle n 𝕜 Etriv IB]
    (s : ∀ x, Etriv x)
    (hs : ∀ x, s x = (1 : 𝕜)) :
    ContMDiff IB (IB.prod 𝓘(𝕜, 𝕜)) n (fun x ↦ Bundle.TotalSpace.mk' 𝕜 x (s x)) := by
  sorry

-- 84. Smoothness of canonical inclusion of base into total space via zero section
lemma Bundle.contMDiff_zeroSection_inclusion
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB] :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (Bundle.zeroSection F E) := by
  sorry

-- 85. Smoothness of lifting of a vector field from base to total space using zero section
lemma Bundle.contMDiff_lift_vectorField_zeroSection
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (X : Tangent B → Tangent B)
    (hX : ContMDiff IB.tangent IB.tangent ⊤ X) :
    ContMDiff IB.tangent (IB.prod 𝓘(𝕜, F)).tangent ⊤
      (fun v ↦ Tangent.map (Bundle.zeroSection F E) (X v)) := by
  sorry

-- 86. Smoothness of induced map on fibers from smooth map of scalars
lemma Bundle.contMDiff_scalar_change
    [NontriviallyNormedField 𝕜]
    [NontriviallyNormedField 𝕜']
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F] [NormedSpace 𝕜' F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (φ : 𝕜 → 𝕜') (hφ : ContDiff 𝕜 n φ) :
    ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜', F)) n
      (fun p : TotalSpace F E ↦ ⟨p.proj, p.2⟩) := by
  sorry

-- 87. Smoothness of integration of a smooth section over compact base (formal)
lemma Bundle.smooth_integral_section_over_compact
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [MeasurableSpace B] [BorelSpace B]
    [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [SecondCountableTopology B]
    [LocallyCompactSpace B]
    [SigmaFinite (MeasureTheory.volume : Measure B)]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) ⊤ (fun x ↦ Bundle.TotalSpace.mk' F x (s x)))
    (K : Set B) (hK : IsCompact K) :
    ∃ v : F, True := by
  sorry

-- 88. Smoothness of evaluation of coordinate change at a fixed vector
lemma Trivialization.contMDiffAt_coordChange_fixed_vector
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [IsManifold IB n B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    (v : F) {x₀ : B} (hx₀ : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ContMDiffAt IB 𝓘(𝕜, F) n
      (fun x ↦ e.coordChange e' x v) x₀ := by
  sorry

-- 89. Smoothness of coordinate change in a neighborhood of base point
lemma Trivialization.contMDiffOn_coordChange_neighborhood
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B]
    [IsManifold IB n B] [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)] [∀ x, TopologicalSpace (E x)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (e e' : Trivialization F (π F E)) [MemTrivializationAtlas e] [MemTrivializationAtlas e']
    {x₀ : B} (hx₀ : x₀ ∈ e.baseSet ∩ e'.baseSet) :
    ∃ U : Set B, IsOpen U ∧ x₀ ∈ U ∧
      ContMDiffOn IB 𝓘(𝕜, F →L[𝕜] F) n
        (fun x ↦ e.coordChangeL 𝕜 e' x) U := by
  sorry

-- 90. Smoothness of the fiberwise linearization of a bundle morphism
lemma Bundle.contMDiff_fiberwise_linearization
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [ChartedSpace HB B] [IsManifold IB (⊤ : WithTop ℕ∞) B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E₁ E₂ : B → Type*) [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F E₁)] [TopologicalSpace (TotalSpace F E₂)]
    [FiberBundle F E₁] [FiberBundle F E₂]
    [VectorBundle 𝕜 F E₁] [VectorBundle 𝕜 F E₂]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E₁ IB]
    [ContMDiffVectorBundle (⊤ : WithTop ℕ∞) F E₂ IB]
    (φ : TotalSpace F E₁ → TotalSpace F E₂)
    (projφ : ∀ p, (φ p).proj = p.proj)
    (hφ : ContMDiff (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) ⊤ φ) :
    ContMDiff IB 𝓘(𝕜, E₁ _ →L[𝕜] E₂ _) ⊤
      (fun x ↦
        Classical.choice (Classical.decEq (E₁ x →L[𝕜] E₂ x))) := by
  sorry

-- 91. Smoothness of the canonical isomorphism between pullback of trivial bundle and trivial bundle
lemma Bundle.contMDiff_pullback_trivial_iso
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B] [TopologicalSpace M]
    [ChartedSpace HB B] [ChartedSpace HM M]
    [IsManifold IB n B] [IsManifold IM n M]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : M → B) (hf : ContMDiff IM IB n f) :
    ContMDiff ((IM.prod 𝓘(𝕜, F))) (IM.prod 𝓘(𝕜, F)) n
      (fun p : TotalSpace F (fun x : M ↦ F) ↦ p) := by
  sorry

-- 92. Smoothness of the projection from Whitney sum to each factor total space
lemma Bundle.contMDiff_whitneySum_proj_fst
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    (F₁ F₂ : Type*) [NormedAddCommGroup F₁] [NormedAddCommGroup F₂]
    [NormedSpace 𝕜 F₁] [NormedSpace 𝕜 F₂]
    (E₁ : B → Type*) (E₂ : B → Type*)
    [∀ x, TopologicalSpace (E₁ x)] [∀ x, TopologicalSpace (E₂ x)]
    [TopologicalSpace (TotalSpace F₁ E₁)] [TopologicalSpace (TotalSpace F₂ E₂)]
    [TopologicalSpace (TotalSpace (F₁ × F₂) (fun x ↦ E₁ x × E₂ x))]
    [FiberBundle F₁ E₁] [FiberBundle F₂ E₂]
    [FiberBundle (F₁ × F₂) (fun x ↦ E₁ x × E₂ x)]
    [VectorBundle 𝕜 F₁ E₁] [VectorBundle 𝕜 F₂ E₂]
    [VectorBundle 𝕜 (F₁ × F₂) (fun x ↦ E₁ x × E₂ x)]
    [ContMDiffVectorBundle n F₁ E₁ IB] [ContMDiffVectorBundle n F₂ E₂ IB]
    [ContMDiffVectorBundle n (F₁ × F₂) (fun x ↦ E₁ x × E₂ x) IB] :
    ContMDiff (IB.prod 𝓘(𝕜, F₁ × F₂)) (IB.prod 𝓘(𝕜, F₁)) n
      (fun p : TotalSpace (F₁ × F₂) (fun x ↦ E₁ x × E₂ x) ↦
        ⟨p.proj, (p.2.1)⟩) := by
  sorry

-- 93. Smoothness of transition maps between bundle charts in `FiberBundle.chartedSpace`
lemma FiberBundle.contMDiff_chartedSpace_trans
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace HB] [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (x y : TotalSpace F E) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      (fun p ↦
        (chartAt (ModelProd HB F) x) (chartAt (ModelProd HB F) y).symm p)
      ((chartAt (ModelProd HB F) y).target ∩
        (chartAt (ModelProd HB F) x).source) := by
  sorry

-- 94. Smoothness of bundle chart composed with trivialization at base projection
lemma FiberBundle.contMDiffAt_chartAt_trivialization_proj
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace HB] [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [TopologicalSpace (TotalSpace F E)]
    [∀ x, TopologicalSpace (E x)] [FiberBundle F E]
    (x : TotalSpace F E) :
    ContMDiffAt (IB.prod 𝓘(𝕜, F)) (ModelProd HB F) n
      (fun p ↦
        (chartAt (ModelProd HB F) x)
          ((trivializationAt F E p.proj) p)) x := by
  sorry

-- 95. Smoothness of section restricted to an open subset
lemma Bundle.contMDiffOn_section_restrict
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x)))
    (U : Set B) (hU : IsOpen U) :
    ContMDiffOn IB (IB.prod 𝓘(𝕜, F)) n
      (fun x : U ↦ Bundle.TotalSpace.mk' F x (s x)) (Set.univ) := by
  sorry

-- 96. Smoothness of bundle projection restricted to an open subset of total space
lemma Bundle.contMDiffOn_proj_restrict_totalSpace
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (V : Set (TotalSpace F E)) (hV : IsOpen V) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) IB n
      (fun p : V ↦ (π F E p)) (Set.univ) := by
  sorry

-- 97. Smoothness of local trivialization restricted to a smaller open subset
lemma Trivialization.contMDiffOn_restrict_source
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (U : Set (TotalSpace F E)) (hU : U ⊆ e.source) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n e U := by
  sorry

-- 98. Smoothness of inverse local trivialization restricted to smaller target
lemma Trivialization.contMDiffOn_symm_restrict_target
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E]
    (e : Trivialization F (π F E)) [MemTrivializationAtlas e]
    (V : Set (B × F)) (hV : V ⊆ e.target) :
    ContMDiffOn (IB.prod 𝓘(𝕜, F)) (IB.prod 𝓘(𝕜, F)) n
      e.toOpenPartialHomeomorph.symm V := by
  sorry

-- 99. Smoothness of fiberwise evaluation of a smooth family of linear maps on a section
lemma Bundle.contMDiff_eval_linear_family_on_section
    [NontriviallyNormedField 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (L : B → F →L[𝕜] F) (hL : ContMDiff IB 𝓘(𝕜, F →L[𝕜] F) n L)
    (s : ∀ x, E x)
    (hs : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s x))) :
    ContMDiff IB (IB.prod 𝓘(𝕜, F)) n
      (fun x ↦ Bundle.TotalSpace.mk' F x (L x (s x))) := by
  sorry

-- 100. Smoothness of pointwise inner product of two smooth sections
lemma Bundle.contMDiff_section_inner
    [IsROrC 𝕜]
    [TopologicalSpace B]
    [ChartedSpace HB B] [IsManifold IB n B]
    [InnerProductSpace 𝕜 F]
    (E : B → Type*) [∀ x, TopologicalSpace (E x)]
    [TopologicalSpace (TotalSpace F E)]
    [FiberBundle F E] [VectorBundle 𝕜 F E]
    [ContMDiffVectorBundle n F E IB]
    (s₁ s₂ : ∀ x, E x)
    (hs₁ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₁ x)))
    (hs₂ : ContMDiff IB (IB.prod 𝓘(𝕜, F)) n (fun x ↦ Bundle.TotalSpace.mk' F x (s₂ x))) :
    ContMDiff IB 𝓘(𝕜, 𝕜) n (fun x ↦ ⟪s₁ x, s₂ x⟫_𝕜) := by
  sorry