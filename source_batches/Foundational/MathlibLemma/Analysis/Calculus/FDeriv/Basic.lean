import Mathlib

theorem HasFDerivAtFilter.congr_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {f' : E →L[𝕜] F} {x : E} {L : Filter E}
    (hL : L ≤ 𝓝 x)
    (h : HasFDerivAtFilter f f' x L)
    (hfg : ∀ᶠ y in L, f y = g y) :
    HasFDerivAtFilter g f' x L := by
  sorry

theorem HasFDerivWithinAt.congr_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {f' : E →L[𝕜] F} {x : E} {s : Set E}
    (h : HasFDerivWithinAt f f' s x)
    (hfg : ∀ᶠ y in 𝓝[s] x, f y = g y) :
    HasFDerivWithinAt g f' s x := by
  sorry

theorem HasFDerivAt.congr_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {f' : E →L[𝕜] F} {x : E}
    (h : HasFDerivAt f f' x)
    (hfg : ∀ᶠ y in 𝓝 x, f y = g y) :
    HasFDerivAt g f' x := by
  sorry

theorem HasFDerivWithinAt.comp_tendsto'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' (g '' s) (g x))
    (hg : HasFDerivWithinAt g g' s x)
    (hmaps : MapsTo g s (g '' s)) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry

theorem HasFDerivAt.comp_tendsto'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {x : E}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasFDerivAt g g' x) :
    HasFDerivAt (fun y => f (g y)) (f'.comp g') x := by
  sorry

theorem HasFDerivWithinAt.comp_left_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : F →L[𝕜] F} {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' s x) :
    HasFDerivWithinAt (fun y => L (f y)) (L.comp f') s x := by
  sorry

theorem HasFDerivAt.comp_left_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : F →L[𝕜] F} {f : E → F} {f' : E →L[𝕜] F}
    {x : E}
    (hf : HasFDerivAt f f' x) :
    HasFDerivAt (fun y => L (f y)) (L.comp f') x := by
  sorry

theorem HasFDerivWithinAt.comp_right_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : E →L[𝕜] E'} {f : E' → F} {f' : E' →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' (L '' s) (L x)) :
    HasFDerivWithinAt (fun y => f (L y)) (f'.comp L) s x := by
  sorry

theorem HasFDerivAt.comp_right_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : E →L[𝕜] E'} {f : E' → F} {f' : E' →L[𝕜] F}
    {x : E}
    (hf : HasFDerivAt f f' (L x)) :
    HasFDerivAt (fun y => f (L y)) (f'.comp L) x := by
  sorry

theorem HasFDerivWithinAt.comp_hasStrictFDerivAt_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {g : E → F} {f' : F →L[𝕜] G} {g' : E →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasStrictFDerivAt f f' (g x))
    (hg : HasFDerivWithinAt g g' s x) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry

theorem HasFDerivWithinAt.comp_hasStrictFDerivAt_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {g : E → F} {f' : F →L[𝕜] G} {g' : E →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' (g '' s) (g x))
    (hg : HasStrictFDerivAt g g' x)
    (hmem : MapsTo g s (g '' s)) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry

theorem HasFDerivAt.comp_hasStrictFDerivAt_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {g : E → F} {f' : F →L[𝕜] G} {g' : E →L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f f' (g x))
    (hg : HasFDerivAt g g' x) :
    HasFDerivAt (fun y => f (g y)) (f'.comp g') x := by
  sorry

theorem HasFDerivAt.comp_hasStrictFDerivAt_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {g : E → F} {f' : F →L[𝕜] G} {g' : E →L[𝕜] F}
    {x : E}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasStrictFDerivAt g g' x) :
    HasFDerivAt (fun y => f (g y)) (f'.comp g') x := by
  sorry

theorem HasStrictFDerivAt.comp_hasStrictFDerivAt
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {g : E → F} {f' : F →L[𝕜] G} {g' : E →L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f f' (g x))
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f (g y)) (f'.comp g') x := by
  sorry

theorem HasFDerivWithinAt.comp_tendsto_image_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s t : Set E} {g : E → E'} {f : E' → F}
    {g' : E →L[𝕜] E'} {f' : E' →L[𝕜] F} {x : E}
    (hg : HasFDerivWithinAt g g' s x)
    (hf : HasFDerivWithinAt f f' (g '' s) (g x))
    (hst : MapsTo g s t) (ht : t ⊆ g '' s) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry

theorem HasStrictFDerivAt.comp_left_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : F ≃L[𝕜] G} {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => L (f y)) ((L : F →L[𝕜] G).comp f') x := by
  sorry

theorem HasStrictFDerivAt.comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G} {f' : F →L[𝕜] G} {x : E}
    (hf : HasStrictFDerivAt f f' (L x)) :
    HasStrictFDerivAt (fun y => f (L y)) (f'.comp (L : E →L[𝕜] F)) x := by
  sorry

theorem HasFDerivWithinAt.comp_left_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : F ≃L[𝕜] G} {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' s x) :
    HasFDerivWithinAt (fun y => L (f y)) ((L : F →L[𝕜] G).comp f') s x := by
  sorry

theorem HasFDerivWithinAt.comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G} {f' : F →L[𝕜] G}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' (L '' s) (L x)) :
    HasFDerivWithinAt (fun y => f (L y)) (f'.comp (L : E →L[𝕜] F)) s x := by
  sorry

theorem Differentiable.comp_left_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : F ≃L[𝕜] G} {f : E → F}
    (hf : Differentiable 𝕜 f) :
    Differentiable 𝕜 fun y => L (f y) := by
  sorry

theorem Differentiable.comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G}
    (hf : Differentiable 𝕜 f) :
    Differentiable 𝕜 fun y => f (L y) := by
  sorry

theorem DifferentiableWithinAt.comp_left_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : F ≃L[𝕜] G} {f : E → F}
    {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    DifferentiableWithinAt 𝕜 (fun y => L (f y)) s x := by
  sorry

theorem DifferentiableWithinAt.comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G}
    {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f (L '' s) (L x)) :
    DifferentiableWithinAt 𝕜 (fun y => f (L y)) s x := by
  sorry

theorem fderivWithin_comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G}
    {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f (L '' s) (L x))
    (hs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 (fun y => f (L y)) s x =
      fderivWithin 𝕜 f (L '' s) (L x) ∘L (L : E →L[𝕜] F) := by
  sorry

theorem fderiv_comp_right_isometry
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E ≃L[𝕜] F} {f : F → G}
    {x : E}
    (hf : DifferentiableAt 𝕜 f (L x)) :
    fderiv 𝕜 (fun y => f (L y)) x = fderiv 𝕜 f (L x) ∘L (L : E →L[𝕜] F) := by
  sorry

theorem fderivWithin_congr_set'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s t : Set E} {x : E} {f : E → F}
    (hst : 𝓝[s] x = 𝓝[t] x) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 f t x := by
  sorry

theorem hasStrictFDerivAt_iff_tendsto_slope_sublinear
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E} :
    HasStrictFDerivAt f f' x ↔
      Tendsto (fun p : E × E => ‖p.1 - p.2‖⁻¹ * ‖f p.1 - f p.2 - f' (p.1 - p.2)‖)
        (𝓝 (x, x)) (𝓝 0) := by
  sorry

theorem HasStrictFDerivAt.hasFDerivAt_of_tendsto
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (h : Tendsto (fun y => f' (y - x) - g' (y - x)) (𝓝 x) (𝓝 0)) :
    HasFDerivAt f g' x := by
  sorry

theorem HasFDerivAt.equivalent_fderivAtFilter_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {f' : E →L[𝕜] F} {s : Set E}
    (hs : s ∈ 𝓝 x)
    (h : HasFDerivAt f f' x) :
    HasFDerivAtFilter f f' x (𝓝[s] x) := by
  sorry

theorem HasFDerivWithinAt.comp_self_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {f' : E →L[𝕜] E}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' s x) :
    HasFDerivWithinAt (f ∘ f) (f'.comp f') s x := by
  sorry

theorem HasFDerivAt.comp_self_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {f' : E →L[𝕜] E}
    {x : E}
    (hf : HasFDerivAt f f' x) :
    HasFDerivAt (f ∘ f) (f'.comp f') x := by
  sorry

theorem DifferentiableWithinAt.comp_self_nhdsWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    DifferentiableWithinAt 𝕜 (f ∘ f) s x := by
  sorry

theorem DifferentiableAt.comp_self_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {f : E → E} {x : E}
    (hf : DifferentiableAt 𝕜 f x) :
    DifferentiableAt 𝕜 (f ∘ f) x := by
  sorry

theorem HasFDerivAtFilter.comp'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {x : E}
    {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {L : Filter E}
    (hf : HasFDerivAtFilter f f' (g x) (map g L))
    (hg : HasFDerivAtFilter g g' x L) :
    HasFDerivAtFilter (fun y => f (g y)) (f'.comp g') x L := by
  sorry

theorem HasFDerivAtFilter.comp_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : E → F} {x : E} {L : Filter E}
    {f' : E →L[𝕜] F} {g : F → G} {g' : F →L[𝕜] G}
    (hf : HasFDerivAtFilter f f' x L)
    (hg : HasFDerivAt g g' (f x)) :
    HasFDerivAtFilter (fun y => g (f y)) (g'.comp f') x L := by
  sorry

theorem HasFDerivAtFilter.comp_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {f : F → G} {x : E} {L : Filter E}
    {f' : F →L[𝕜] G} {g : E → F} {g' : E →L[𝕜] F}
    (hf : HasFDerivAtFilter g g' x L)
    (hg : HasFDerivAt f f' (g x)) :
    HasFDerivAtFilter (fun y => f (g y)) (f'.comp g') x L := by
  sorry

theorem HasFDerivWithinAt.comp_tendsto_image_inter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {u : Set E'} {g : E → E'} {g' : E →L[𝕜] E'}
    {f : E' → F} {f' : E' →L[𝕜] F} {x : E}
    (hg : HasFDerivWithinAt g g' s x)
    (hf : HasFDerivWithinAt f f' (g '' s ∩ u) (g x))
    (hx : g x ∈ u) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  sorry

theorem HasFDerivWithinAt.of_eqOn_closedBall
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {r : ℝ} {f g : E → F} {f' : E →L[𝕜] F} :
    HasFDerivWithinAt f f' (Metric.closedBall x r) x →
      (EqOn f g (Metric.closedBall x r)) →
      HasFDerivWithinAt g f' (Metric.closedBall x r) x := by
  sorry

theorem HasFDerivAt.of_local_eqOn
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {f g : E → F} {f' : E →L[𝕜] F}
    (hf : HasFDerivAt f f' x)
    (h : ∀ᶠ y in 𝓝 x, f y = g y) :
    HasFDerivAt g f' x := by
  sorry

theorem HasFDerivAt.unique_zero_of_isConst
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {c : F} {f' : E →L[𝕜] F}
    (h : HasFDerivAt (fun _ : E => c) f' x) :
    f' = 0 := by
  sorry

theorem HasFDerivWithinAt.unique_zero_of_isConst
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {s : Set E} {c : F} {f' : E →L[𝕜] F}
    (h : HasFDerivWithinAt (fun _ : E => c) f' s x) :
    f' = 0 := by
  sorry

theorem DifferentiableAt.closure_eqOn_fderivWithin
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F}
    (hf : DifferentiableOn 𝕜 f s)
    (hx : x ∈ closure s)
    (hxs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 f s x = fderiv 𝕜 f x := by
  sorry

theorem DifferentiableOn.fderivWithin_eq_fderiv_on_closed_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s t : Set E} {f : E → F} {x : E}
    (hf : DifferentiableOn 𝕜 f t)
    (hst : s ⊆ t)
    (hs : IsClosed s)
    (hx : x ∈ s)
    (hxs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 f t x := by
  sorry

theorem HasFDerivAt.norm_nonneg_iff_opNorm_nonneg
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {f : E → F} {f' : E →L[𝕜] F} :
    HasFDerivAt f f' x →
    0 ≤ ‖f'‖ := by
  sorry

theorem differentiableOn_Union_closed_ball
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : E → F) :
    (∀ R : ℝ, 0 < R → DifferentiableOn 𝕜 f (Metric.closedBall (0 : E) R)) →
    Differentiable 𝕜 f := by
  sorry

theorem DifferentiableAt.comp_closedEmbedding_nhds
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 (fun y => e (f y)) x) :
    DifferentiableAt 𝕜 f x := by
  sorry

theorem hasFDerivWithinAt_iff_tangentConeAt
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {f : E → F} {x : E} {f' : E →L[𝕜] F} :
    HasFDerivWithinAt f f' s x ↔
    (HasFDerivAtFilter f f' x (𝓝[s] x)) := by
  sorry

theorem HasFDerivAtFilter.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E} {L : Filter E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivAtFilter (fun y => e (f y)) e' x L)
    (hcomp : e'.comp f' = e') :
    HasFDerivAtFilter f f' x L := by
  sorry

theorem HasFDerivAt.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivAt (fun y => e (f y)) e' x)
    (hcomp : e'.comp f' = e') :
    HasFDerivAt f f' x := by
  sorry

theorem HasFDerivWithinAt.comp_closedEmbedding_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : F → G} (he : ClosedEmbedding e)
    {f : E → F} {x : E} {s : Set E}
    {f' : E →L[𝕜] F} {e' : F →L[𝕜] G}
    (hf : HasFDerivWithinAt (fun y => e (f y)) e' s x)
    (hcomp : e'.comp f' = e') :
    HasFDerivWithinAt f f' s x := by
  sorry

theorem DifferentiableWithinAt.hasFDerivWithinAt_eq_of_eqOn
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x)
    (hfg : EqOn f g s) :
    fderivWithin 𝕜 f s x = fderivWithin 𝕜 g s x := by
  sorry

theorem differentiableOn_closedBall_iff_locally
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (f : E → F) {x : E} {r : ℝ} (hr : 0 < r) :
    DifferentiableOn 𝕜 f (Metric.closedBall x r) ↔
      ∀ y ∈ Metric.closedBall x r, DifferentiableAt 𝕜 f y := by
  sorry

theorem HasStrictFDerivAt.comp_closedBall_lipschitzOnWith
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {f : E → F} {f' : E →L[𝕜] F}
    (hf : HasStrictFDerivAt f f' x) :
    ∃ r > 0, ∃ C, LipschitzOnWith C f (Metric.closedBall x r) := by
  sorry

theorem HasStrictFDerivAt.hölderOnWith_of_le_one
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {x : E} {f : E → F} {f' : E →L[𝕜] F}
    (hf : HasStrictFDerivAt f f' x)
    {α : ℝ} (hα : 0 < α ∧ α ≤ 1) :
    ∃ r > 0, ∃ C, ∀ y z ∈ Metric.ball x r,
      ‖f y - f z‖ ≤ C * ‖y - z‖ ^ (α : ℝ) := by
  sorry

theorem DifferentiableAt.hasFDerivAtFilter_nhdsWithin_of_subset_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F}
    (hf : DifferentiableAt 𝕜 f x)
    (hxs : x ∈ closure s) :
    HasFDerivAtFilter f (fderiv 𝕜 f x) x (𝓝[s] x) := by
  sorry

theorem HasFDerivWithinAt.image_eq_local_subspace_image
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {x : E} {f : E → F} {f' : E →L[𝕜] F}
    (hf : HasFDerivWithinAt f f' s x) :
    f' '' (tangentConeAt 𝕜 s x) ⊆ tangentConeAt 𝕜 (f '' s) (f x) := by
  sorry

theorem HasFDerivAt.subsingleton_preimage_of_subsingleton_kernel
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasFDerivAt f f' x)
    (hker : (ker f').Subsingleton) :
    ∀ᶠ y in 𝓝 x, {z | f z = f y} ⊆ {x} := by
  sorry

theorem HasFDerivAtFilter.comp_tendsto_closedBall'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {x : E}
    {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {L : Filter E}
    (hf : HasFDerivAtFilter f f' (g x) (map g L))
    (hg : HasFDerivAtFilter g g' x L)
    (hbounded : ∀ᶠ y in L, y ∈ Metric.closedBall x 1) :
    HasFDerivAtFilter (fun y => f (g y)) (f'.comp g') x L := by
  sorry

theorem HasFDerivWithinAt.congr_of_eventuallyEqOn
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {f' g' : E →L[𝕜] F}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' s x)
    (hg : HasFDerivWithinAt g g' s x)
    (hfg : ∀ᶠ y in 𝓝[s] x, f y = g y) :
    f' = g' := by
  sorry

theorem DifferentiableWithinAt.comp_closedEmbedding_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {e : E → F} (he : ClosedEmbedding e)
    {f : F → G} {s : Set E} {x : E}
    (hf : DifferentiableWithinAt 𝕜 (fun y => f (e y)) s x) :
    DifferentiableWithinAt 𝕜 f (e '' s) (e x) := by
  sorry

theorem fderivWithin_comp_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    {s : Set E} {x : E}
    (hg : DifferentiableWithinAt 𝕜 g (f '' s) (f x))
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hs : UniqueDiffWithinAt 𝕜 s x) :
    fderivWithin 𝕜 (fun y => g (f y)) s x =
      fderivWithin 𝕜 g (f '' s) (f x) ∘L fderivWithin 𝕜 f s x := by
  sorry

theorem fderiv_comp_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    {x : E}
    (hg : DifferentiableAt 𝕜 g (f x))
    (hf : DifferentiableAt 𝕜 f x) :
    fderiv 𝕜 (fun y => g (f y)) x =
      fderiv 𝕜 g (f x) ∘L fderiv 𝕜 f x := by
  sorry

theorem DifferentiableWithinAt.comp_of_mem_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    {s : Set E} {x : E}
    (hg : DifferentiableAt 𝕜 g (f x))
    (hf : DifferentiableWithinAt 𝕜 f s x)
    (hx : x ∈ closure s) :
    DifferentiableWithinAt 𝕜 (fun y => g (f y)) s x := by
  sorry

theorem Differentiable.comp_of_mem_closure
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    (hg : Differentiable 𝕜 g)
    (hf : Differentiable 𝕜 f) :
    Differentiable 𝕜 fun y => g (f y) := by
  sorry

theorem DifferentiableOn.comp_hasFDerivWithinAt_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {g : F → G} {f : E → F}
    {s : Set E}
    (hg : DifferentiableOn 𝕜 g (f '' s))
    (hf : DifferentiableOn 𝕜 f s) :
    DifferentiableOn 𝕜 (fun y => g (f y)) s := by
  sorry

theorem HasStrictFDerivAt.hasFDerivAtFilter_nhdsWithin'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F}
    {x : E} {s : Set E}
    (hf : HasStrictFDerivAt f f' x) :
    HasFDerivAtFilter f f' x (𝓝[s] x) := by
  sorry

theorem HasStrictFDerivAt.hasFDerivWithinAt_of_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F}
    {x : E} {s : Set E}
    (hf : HasStrictFDerivAt f f' x)
    (hs : s ∈ 𝓝 x) :
    HasFDerivWithinAt f f' s x := by
  sorry

theorem DifferentiableAt.isBigO_sub_pow_two
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 f x) :
    (fun y => f y - f x - fderiv 𝕜 f x (y - x)) =O[𝓝 x] fun y => ‖y - x‖^2 := by
  sorry

theorem hasFDerivAt_iff_isLittleO_nhds_zero_norm
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {f' : E →L[𝕜] F} :
    HasFDerivAt f f' x ↔
      (fun h : E => ‖f (x + h) - f x - f' h‖) =o[𝓝 0] fun h => ‖h‖ := by
  sorry

theorem HasFDerivAtFilter.comp_tendsto_closedBall_centered'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {x : E}
    {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {L : Filter E} {r : ℝ}
    (hf : HasFDerivAtFilter f f' (g x) (map g L))
    (hg : HasFDerivAtFilter g g' x L)
    (hbounded : ∀ᶠ y in L, y ∈ Metric.ball x r) :
    HasFDerivAtFilter (fun y => f (g y)) (f'.comp g') x L := by
  sorry

theorem DifferentiableWithinAt.congr_on_ball'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f g : E → F} {x : E} {r : ℝ}
    (hf : DifferentiableOn 𝕜 f (Metric.ball x r))
    (hfg : EqOn f g (Metric.ball x r)) :
    DifferentiableOn 𝕜 g (Metric.ball x r) := by
  sorry

theorem HasFDerivAt.comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G}
    {f' : G →L[𝕜] E} :
    HasFDerivAt f f' x →
    HasFDerivAt (fun y : G => (fun _ : F => c) (f y)) (0 : G →L[𝕜] F) x := by
  sorry

theorem HasFDerivAt.comp_const_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G}
    {f' : G →L[𝕜] F} :
    HasFDerivAt f f' x →
    HasFDerivAt (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x := by
  sorry

theorem hasFDerivAtFilter_iff_norm_sub_le
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {f' : E →L[𝕜] F} {L : Filter E} :
    HasFDerivAtFilter f f' x L ↔
      ∀ ε > 0,
        ∀ᶠ y in L, ‖f y - f x - f' (y - x)‖ ≤ ε * ‖y - x‖ := by
  sorry

theorem hasFDerivAt_iff_norm_sub_le
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {f' : E →L[𝕜] F} :
    HasFDerivAt f f' x ↔
      ∀ ε > 0,
        ∀ᶠ y in 𝓝 x, ‖f y - f x - f' (y - x)‖ ≤ ε * ‖y - x‖ := by
  sorry

theorem hasFDerivWithinAt_iff_norm_sub_le
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {s : Set E} {f' : E →L[𝕜] F} :
    HasFDerivWithinAt f f' s x ↔
      ∀ ε > 0,
        ∀ᶠ y in 𝓝[s] x, ‖f y - f x - f' (y - x)‖ ≤ ε * ‖y - x‖ := by
  sorry

theorem DifferentiableAt.comp_continuousLinearMap_left
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : F →L[𝕜] F} {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 f x) :
    DifferentiableAt 𝕜 (fun y => L (f y)) x := by
  sorry

theorem DifferentiableAt.comp_continuousLinearMap_right
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {L : E →L[𝕜] E} {f : E → F} {x : E}
    (hf : DifferentiableAt 𝕜 f (L x)) :
    DifferentiableAt 𝕜 (fun y => f (L y)) x := by
  sorry

theorem HasFDerivWithinAt.comp_continuousLinearMap_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {L : E →L[𝕜] F} {f : F → G} {f' : F →L[𝕜] G}
    {s : Set E} {x : E}
    (hf : HasFDerivWithinAt f f' (L '' s) (L x)) :
    HasFDerivWithinAt (fun y => f (L y)) (f'.comp L) s x := by
  sorry

theorem hasFDerivAtFilter_iff_isLittleO_norm_sq
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E → F} {x : E} {f' : E →L[𝕜] F} {L : Filter E} :
    HasFDerivAtFilter f f' x L ↔
      (fun y => f y - f x - f' (y - x)) =o[L] fun y => (‖y - x‖ : 𝕜) := by
  sorry

theorem HasFDerivWithinAt.comp_closedBall_subset'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'} {f' : E' →L[𝕜] F} {g' : E →L[𝕜] E'}
    {x : E} {r : ℝ}
    (hf : HasFDerivAt f f' (g x))
    (hg : HasFDerivWithinAt g g' (Metric.closedBall x r) x)
    (himg : g '' Metric.closedBall x r ⊆ Metric.closedBall (g x) r) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') (Metric.closedBall x r) x := by
  sorry

theorem DifferentiableOn.comp_closedBall_subset'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {f : E' → F} {g : E → E'}
    {r : ℝ}
    (hf : DifferentiableOn 𝕜 f (Metric.closedBall (g 0) r))
    (hg : DifferentiableOn 𝕜 g (Metric.closedBall 0 r))
    (himg : g '' Metric.closedBall 0 r ⊆ Metric.closedBall (g 0) r) :
    DifferentiableOn 𝕜 (fun y => f (g y)) (Metric.closedBall 0 r) := by
  sorry

theorem fderivWithin_comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {c : F} {f : E → E}
    {s : Set E} {x : E} :
    fderivWithin 𝕜 (fun y => (fun _ : F => c) (c)) s x = 0 := by
  sorry

theorem fderiv_comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {c : F} {f : E → E} {x : E} :
    fderiv 𝕜 (fun y => (fun _ : F => c) (c)) x = 0 := by
  sorry

theorem DifferentiableAt.comp_const_left'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G} :
    DifferentiableAt 𝕜 f x →
    DifferentiableAt 𝕜 (fun y : G => (fun _ : F => c) (c)) x := by
  sorry

theorem DifferentiableAt.comp_const_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G} :
    DifferentiableAt 𝕜 f x →
    DifferentiableAt 𝕜 (fun y : G => (fun _ : E => c) (c)) x := by
  sorry

theorem HasFDerivAtFilter.comp_const_left_filter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : F} {f : G → E} {x : G} {L : Filter G}
    {f' : G →L[𝕜] E} :
    HasFDerivAtFilter f f' x L →
    HasFDerivAtFilter (fun y : G => (fun _ : F => c) (c)) (0 : G →L[𝕜] F) x L := by
  sorry

theorem HasFDerivAtFilter.comp_const_right_filter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G} {L : Filter G}
    {f' : G →L[𝕜] F} :
    HasFDerivAtFilter f f' x L →
    HasFDerivAtFilter (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x L := by
  sorry
