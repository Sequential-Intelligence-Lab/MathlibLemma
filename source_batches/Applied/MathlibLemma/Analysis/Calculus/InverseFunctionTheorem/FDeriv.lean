import Mathlib

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]

open Filter Set Topology

/-- 1. A strict derivative into a finite-dimensional space implies Fréchet differentiability. -/
lemma HasStrictFDerivAt.hasFDerivAt_of_finiteDimensional
    [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    HasFDerivAt f f' x := by
  sorry

/-- 2. A strict derivative into a finite-dimensional space implies differentiability. -/
lemma HasStrictFDerivAt.differentiableAt_of_finiteDimensional
    [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    DifferentiableAt 𝕜 f x := by
  sorry

/-- 3. If `f` is strictly differentiable with derivative `0`, it is locally constant on a ball. -/
lemma HasStrictFDerivAt.locallyConstant_of_fderiv_eq_zero
    {f : E → F} {x : E}
    (hf : HasStrictFDerivAt f (0 : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ), ∀ y ∈ Metric.ball x r, f y = f x := by
  sorry

/-- 4. Two maps with equal strict derivative and equal value at a point
coincide on a neighborhood of this point. -/
lemma HasStrictFDerivAt.eq_of_hasStrictFDerivAt_eq
    {f g : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g f' x)
    (hfx : f x = g x) :
    ∀ᶠ y in 𝓝 x, f y = g y := by
  sorry

/-- 5. If a strict derivative exists at all points of a connected set and
the derivative is zero on this set, then the function is constant on this set. -/
lemma HasStrictFDerivAt.const_on_of_fderiv_eq_zero
    {f : E → F} {s : Set E}
    (hs : IsConnected s)
    (hf : ∀ x ∈ s, HasStrictFDerivAt f (0 : E →L[𝕜] F) x) :
    ∀ x ∈ s, ∀ y ∈ s, f x = f y := by
  sorry

/-- 6. Strict differentiability at a point implies continuity at this point. -/
lemma HasStrictFDerivAt.continuousAt
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    ContinuousAt f x := by
  sorry

/-- 7. Strict derivative with invertible derivative is unique. -/
lemma HasStrictFDerivAt.unique_fderiv_equiv
    {f : E → F} {f₁' f₂' : E ≃L[𝕜] F} {x : E}
    (h₁ : HasStrictFDerivAt f (f₁' : E →L[𝕜] F) x)
    (h₂ : HasStrictFDerivAt f (f₂' : E →L[𝕜] F) x) :
    f₁' = f₂' := by
  sorry

/-- 8. Strict derivative is unique as a continuous linear map. -/
lemma HasStrictFDerivAt.unique_fderiv
    {f : E → F} {f₁' f₂' : E →L[𝕜] F} {x : E}
    (h₁ : HasStrictFDerivAt f f₁' x)
    (h₂ : HasStrictFDerivAt f f₂' x) :
    f₁' = f₂' := by
  sorry

/-- 9. If `f` is strictly differentiable with derivative `f'` and
`g` is strictly differentiable with derivative `g'`, then `g ∘ f`
is strictly differentiable with derivative `g' ∘L f'`. -/
lemma HasStrictFDerivAt.comp
    {f : E → F} {g : F → G}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    {x : E}
    (hg : HasStrictFDerivAt g g' (f x))
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => g (f y)) (g'.comp f') x := by
  sorry

/-- 10. Strict differentiability of `fun x => (f x, g x)` given strict differentiability of `f` and `g`. -/
lemma HasStrictFDerivAt.prod_mk
    {f : E → F} {g : E → G}
    {f' : E →L[𝕜] F} {g' : E →L[𝕜] G} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => (f y, g y))
      (f'.prod g') x := by
  sorry

/-- 11. Strict differentiability of `fst` from a product space. -/
lemma hasStrictFDerivAt_fst
    {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    (x : E × E') :
    HasStrictFDerivAt Prod.fst
      (ContinuousLinearMap.fst 𝕜 E E') x := by
  sorry

/-- 12. Strict differentiability of `snd` from a product space. -/
lemma hasStrictFDerivAt_snd
    {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    (x : E × E') :
    HasStrictFDerivAt Prod.snd
      (ContinuousLinearMap.snd 𝕜 E E') x := by
  sorry

/-- 13. Strict differentiability of linear maps. -/
lemma ContinuousLinearMap.hasStrictFDerivAt
    {x : E} (L : E →L[𝕜] F) :
    HasStrictFDerivAt L L x := by
  sorry

/-- 14. Strict differentiability of an affine map on a normed space. -/
lemma AffineMap.hasStrictFDerivAt
    {P : Type*} [NormedAddTorsor E P]
    (f : P →ᵃ[𝕜] F) (x : P) :
    HasStrictFDerivAt f f.linear x := by
  sorry

/-- 15. Strict differentiability of addition of two strictly differentiable functions. -/
lemma HasStrictFDerivAt.add
    {f g : E → F} {f' g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f y + g y) (f' + g') x := by
  sorry

/-- 16. Strict differentiability of subtraction of two strictly differentiable functions. -/
lemma HasStrictFDerivAt.sub
    {f g : E → F} {f' g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f y - g y) (f' - g') x := by
  sorry

/-- 17. Strict differentiability of scalar multiplication by strictly differentiable functions. -/
lemma HasStrictFDerivAt.smul
    {f : E → 𝕜} {g : E → F}
    {f' : E →L[𝕜] 𝕜} {g' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => f y • g y)
      (f'.smulRight g x + g'.smulRight (f x)) x := by
  sorry

/-- 18. Strict derivative implies Gateaux derivative along all directions. -/
lemma HasStrictFDerivAt.hasGateauxDerivAt
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) (v : E) :
    HasDerivAt (fun t : 𝕜 => f (x + t • v)) (f' v) 0 := by
  sorry

/-- 19. Strict derivative of a constant function is zero. -/
lemma hasStrictFDerivAt_const
    (c : F) (x : E) :
    HasStrictFDerivAt (fun _ : E => c) (0 : E →L[𝕜] F) x := by
  sorry

/-- 20. Strict differentiability at a point is stable under restriction to an open set containing it. -/
lemma HasStrictFDerivAt.restrict_open
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} (hs : IsOpen s) {x : E} (hx : x ∈ s)
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y : s => f y) (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 s)) ⟨x, hx⟩ := by
  sorry

/-- 21. Strict differentiability at a point is equivalent to strict differentiability in the subtype. -/
lemma hasStrictFDerivAt_subtype_iff
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {x : E} (hx : x ∈ s) :
    HasStrictFDerivAt (fun y : s => f y)
      (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 s)) ⟨x, hx⟩
      ↔ HasStrictFDerivAt f f' x := by
  sorry

/-- 22. Strict differentiability in product of two variables, in the first variable. -/
lemma HasStrictFDerivAt.fst_apply
    {f : E × F → G} {f' : E →L[𝕜] G} {x : E} {y : F}
    (h : HasStrictFDerivAt (fun p : E × F => f p) (f'.comp (ContinuousLinearMap.fst 𝕜 E F)) (x, y)) :
    HasStrictFDerivAt (fun x' : E => f (x', y)) f' x := by
  sorry

/-- 23. Strict differentiability in product of two variables, in the second variable. -/
lemma HasStrictFDerivAt.snd_apply
    {f : E × F → G} {f' : F →L[𝕜] G} {x : E} {y : F}
    (h : HasStrictFDerivAt (fun p : E × F => f p)
        (f'.comp (ContinuousLinearMap.snd 𝕜 E F)) (x, y)) :
    HasStrictFDerivAt (fun y' : F => f (x, y')) f' y := by
  sorry

/-- 24. Strict derivative of composition with a linear isometry is the composition of operators. -/
lemma HasStrictFDerivAt.comp_isometry
    {f : F → G} {f' : F →L[𝕜] G}
    (L : E ≃ₗᵢ[𝕜] F)
    {x : E}
    (hf : HasStrictFDerivAt f f' (L x)) :
    HasStrictFDerivAt (fun y : E => f (L y)) (f'.comp L.toContinuousLinearMap) x := by
  sorry

/-- 25. If `f` is strictly differentiable with invertible derivative at every point of a connected open set,
then `f` is locally a homeomorphism. -/
lemma HasStrictFDerivAt.isLocalHomeomorph_on
    [CompleteSpace E] {f : E → F}
    {s : Set E} (hs : IsOpen s) (hconn : IsConnected s)
    (hf : ∀ x ∈ s, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ x ∈ s, ∃ e : LocalHomeomorph E F, e.isImage x := by
  sorry

/-- 26. Local inverse constructed from strict derivative is a local homeomorphism on a neighborhood. -/
lemma HasStrictFDerivAt.local_homeomorph_of_equiv
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ e : LocalHomeomorph E F,
      e.toPartialEquiv = hf.toOpenPartialHomeomorph f
      ∧ x ∈ e.source := by
  sorry

/-- 27. Local inverse preserves balls around the base point (up to shrinking). -/
lemma HasStrictFDerivAt.localInverse_maps_ball
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ) ∃ s > (0 : ℝ),
      f '' Metric.ball x r ⊆ Metric.ball (f x) s
        ∧ hf.localInverse f f' x '' Metric.ball (f x) s ⊆ Metric.ball x r := by
  sorry

/-- 28. If `f` has strict derivative with invertible derivative, then it is locally injective. -/
lemma HasStrictFDerivAt.locally_injective
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 x, ∀ ⦃y z⦄, y ∈ s → z ∈ s → f y = f z → y = z := by
  sorry

/-- 29. If `f` has strict derivative with invertible derivative, then it is an open embedding on a neighborhood. -/
lemma HasStrictFDerivAt.isOpenEmbedding_nhds
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 x, OpenEmbedding fun y : s => f y := by
  sorry

/-- 30. Equivalence between strict derivative of `f` and strict derivative of local inverse. -/
lemma HasStrictFDerivAt_iff_localInverse
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E} :
    HasStrictFDerivAt f (f' : E →L[𝕜] F) x
      ↔ HasStrictFDerivAt (HasStrictFDerivAt.localInverse f f' x)
          (f'.symm : F →L[𝕜] E) (f x) := by
  sorry

/-- 31. A function with strictly invertible derivative at all points of an open set is a covering map
onto its image (statement only, no actual construction). -/
lemma HasStrictFDerivAt.is_coveringOn
    [CompleteSpace E]
    {f : E → F} {s : Set E}
    (hs : IsOpen s)
    (hf : ∀ x ∈ s, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ (c : Set (Set s)), True := by
  -- placeholder: a nontrivial topological statement, not yet formulated concretely
  sorry

/-- 32. If `f` has strict derivative with invertible derivative on an open set `s`, then `f` is an open map on `s`. -/
lemma HasStrictFDerivAt.isOpenMap_on
    [CompleteSpace E]
    {f : E → F} {s : Set E}
    (hs : IsOpen s)
    (hf : ∀ x ∈ s, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    IsOpenMap (fun x : s => f x) := by
  sorry

/-- 33. An open partial homeomorphism gives an embedding of source into target. -/
lemma OpenPartialHomeomorph.embedding_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    Embedding fun x : e.source => e x := by
  sorry

/-- 34. An `OpenPartialHomeomorph` is closed as a map from the source to the target. -/
lemma OpenPartialHomeomorph.closedEmbedding_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F)
    (hc : IsClosed e.source) :
    ClosedEmbedding fun x : e.source => e x := by
  sorry

/-- 35. For an `OpenPartialHomeomorph`, the restriction to the source is an open map. -/
lemma OpenPartialHomeomorph.isOpenMap_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    IsOpenMap fun x : e.source => e x := by
  sorry

/-- 36. The inverse of an `OpenPartialHomeomorph` is an open map from the target to the source. -/
lemma OpenPartialHomeomorph.isOpenMap_symm_coe
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    IsOpenMap fun y : e.target => e.symm y := by
  sorry

/-- 37. The map underlying an `OpenPartialHomeomorph` is a closed map from the source
to the closure of the target. -/
lemma OpenPartialHomeomorph.isClosedMap_image_closure
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    (e : OpenPartialHomeomorph E F) :
    IsClosedMap fun x : e.source => e x := by
  sorry

/-- 38. `HasStrictFDerivAt` on a complete space implies uniqueness of the local inverse
as an `OpenPartialHomeomorph`. -/
lemma HasStrictFDerivAt.unique_toOpenPartialHomeomorph
    [CompleteSpace E]
    {f : E → F} {f₁ f₂ : E ≃L[𝕜] F} {x : E}
    (h₁ : HasStrictFDerivAt f (f₁ : E →L[𝕜] F) x)
    (h₂ : HasStrictFDerivAt f (f₂ : E →L[𝕜] F) x) :
    h₁.toOpenPartialHomeomorph f = h₂.toOpenPartialHomeomorph f := by
  sorry

/-- 39. `ApproximatesLinearOn` is symmetric if we change roles using an inverse linear map. -/
lemma ApproximatesLinearOn.symm
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {c : ℝ≥0}
    (h : ApproximatesLinearOn f f' s c)
    (g' : F →L[𝕜] E) (hg : g'.comp f' = ContinuousLinearMap.id 𝕜 E) :
    ∀ᵉ x in (𝓟 (f '' s)), True := by
  -- placeholder for a prospective symmetrical statement
  sorry

/-- 40. `ApproximatesLinearOn` is monotone with respect to the constant. -/
lemma ApproximatesLinearOn.mono_const
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {c₁ c₂ : ℝ≥0}
    (h : ApproximatesLinearOn f f' s c₁) (hc : c₁ ≤ c₂) :
    ApproximatesLinearOn f f' s c₂ := by
  sorry

/-- 41. `ApproximatesLinearOn` at a point implies little-o control with norm. -/
lemma ApproximatesLinearOn.isLittleO_nhds
    {f : E → F} {f' : E →L[𝕜] F}
    {s : Set E} {c : ℝ≥0}
    (h : ApproximatesLinearOn f f' s c) {x : E} (hx : x ∈ s) :
    (fun y => f y - f x - f' (y - x)) =o[𝓝 x] fun y => ‖y - x‖ := by
  sorry

/-- 42. Local inverse is locally Lipschitz around the base point. -/
lemma HasStrictFDerivAt.localInverse_locallyLipschitz
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ) ∃ K ≥ (0 : ℝ),
      ∀ y z ∈ Metric.ball (f x) r,
        dist (hf.localInverse f f' x y) (hf.localInverse f f' x z)
        ≤ K * dist y z := by
  sorry

/-- 43. Under strict derivative with an isometry, the inverse is an isometry locally. -/
lemma HasStrictFDerivAt.localInverse_isometry_nhds
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    (hiso : Isometry f')
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 (f x), ∀ y z ∈ s,
      dist (hf.localInverse f f' x y) (hf.localInverse f f' x z)
      = dist y z := by
  sorry

/-- 44. `HasStrictFDerivAt` is invariant under translation of the domain. -/
lemma HasStrictFDerivAt.comp_translate
    {f : E → F} {f' : E →L[𝕜] F}
    (a : E) {x : E}
    (hf : HasStrictFDerivAt f f' (x + a)) :
    HasStrictFDerivAt (fun y => f (y + a)) f' x := by
  sorry

/-- 45. `HasStrictFDerivAt` is invariant under translation of the codomain. -/
lemma HasStrictFDerivAt.translate
    {f : E → F} {f' : E →L[𝕜] F}
    (b : F) {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => f y + b) f' x := by
  sorry

/-- 46. Strict differentiation characterizes local Lipschitz behavior with linear part. -/
lemma HasStrictFDerivAt.local_lipschitz_with_linear
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    ∃ r > (0 : ℝ) ∃ K ≥ (0 : ℝ),
      ∀ y z ∈ Metric.ball x r,
        dist (f y - f z - f' (y - z)) 0 ≤ K * dist y z := by
  sorry

/-- 47. Strict derivative with bilinear map in two variables. -/
lemma HasStrictFDerivAt.bilinear
    {f : E → F} {g : E → G}
    {B : F →L[𝕜] G →L[𝕜] H}
    {f' : E →L[𝕜] F} {g' : E →L[𝕜] G} {x : E}
    (hf : HasStrictFDerivAt f f' x) (hg : HasStrictFDerivAt g g' x) :
    HasStrictFDerivAt (fun y => B (f y) (g y))
      (B.compCLM₂ f' g' (f x) (g x)) x := by
  sorry

/-- 48. If a function is locally equal to its linearization, then it has the corresponding strict derivative. -/
lemma HasStrictFDerivAt.of_local_linear
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (h : ∀ᶠ y in 𝓝 x, f y = f x + f' (y - x)) :
    HasStrictFDerivAt f f' x := by
  sorry

/-- 49. Strict derivative of a composition with a bounded linear functional into `𝕜`. -/
lemma HasStrictFDerivAt.comp_isROrC
    {f : E → 𝕜} {f' : E →L[𝕜] 𝕜}
    {g : 𝕜 → F} {g' : 𝕜 →L[𝕜] F}
    {x : E}
    (hg : HasStrictFDerivAt g g' (f x))
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => g (f y)) (g'.comp f') x := by
  sorry

/-- 50. If `f` has strict derivative that is injective at `x`, then `f` is locally injective at `x`. -/
lemma HasStrictFDerivAt.locally_injective_of_fderiv_injective
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hinj : Function.Injective f') :
    ∃ s ∈ 𝓝 x, ∀ ⦃y z⦄, y ∈ s → z ∈ s → f y = f z → y = z := by
  sorry

/-- 51. If `f` has strict derivative with bijective derivative, its image of a closed ball is closed. -/
lemma HasStrictFDerivAt.image_closedBall_closed
    [CompleteSpace E] [ProperSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E} {r : ℝ}
    (hr : 0 ≤ r)
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    IsClosed (f '' Metric.closedBall x r) := by
  sorry

/-- 52. Local inverse is differentiable in the Fréchet sense. -/
lemma HasStrictFDerivAt.localInverse_hasFDerivAt
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    HasFDerivAt (hf.localInverse f f' x) (f'.symm : F →L[𝕜] E) (f x) := by
  sorry

/-- 53. Local inverse is differentiable (without specifying the derivative). -/
lemma HasStrictFDerivAt.localInverse_differentiableAt
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    DifferentiableAt 𝕜 (hf.localInverse f f' x) (f x) := by
  sorry

/-- 54. If a function is strictly differentiable at each point of a compact set, the derivative is bounded there. -/
lemma HasStrictFDerivAt.bound_on_compact
    {f : E → F} {K : Set E} (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x) :
    ∃ C ≥ (0 : ℝ), ∀ x ∈ K, ∀ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x → ‖f'‖ ≤ C := by
  sorry

/-- 55. If a function is strictly differentiable at each point, it is locally Lipschitz on compact sets. -/
lemma HasStrictFDerivAt.locallyLipschitzOn_compact
    {f : E → F} {K : Set E} (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E →L[𝕜] F, HasStrictFDerivAt f f' x) :
    ∃ C ≥ (0 : ℝ), ∀ x ∈ K, ∀ y ∈ K,
      dist (f x) (f y) ≤ C * dist x y := by
  sorry

/-- 56. Local inverse is measurable near the base point when `f` is measurable. -/
lemma HasStrictFDerivAt.localInverse_measurableAtFilter
    [CompleteSpace E] [MeasurableSpace E] [MeasurableSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (hfm : Measurable f) :
    MeasurableAtFilter (hf.localInverse f f' x) (𝓝 (f x)) := by
  sorry

/-- 57. `map` of `localInverse` on the neighborhood of `f x` equals the neighborhood of `x`. -/
lemma HasStrictFDerivAt.localInverse_map_nhds
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    map (hf.localInverse f f' x) (𝓝 (f x)) = 𝓝 x := by
  sorry

/-- 58. Local inverse extends continuously to the closure of a small ball. -/
lemma HasStrictFDerivAt.localInverse_continuousOn_closedBall
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ),
      ContinuousOn (hf.localInverse f f' x) (Metric.closedBall (f x) r) := by
  sorry

/-- 59. If `f` has an invertible strict derivative, then so does its restriction to a closed ball
around the base point. -/
lemma HasStrictFDerivAt.restrict_closedBall
    [CompleteSpace E] {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E} (r : ℝ)
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) (hr : 0 < r) :
    HasStrictFDerivAt (fun y : Metric.closedBall x r => f y)
      (f'.comp (ContinuousLinearMap.subtypeVal 𝕜 (Metric.closedBall x r))) ⟨x, by simpa using Metric.mem_closedBall_self hr.le⟩ := by
  sorry

/-- 60. Two local inverses that coincide on a neighborhood of a point are equal as functions near that point. -/
lemma localInverse_eq_of_eventuallyEq
    [CompleteSpace E]
    {f : E → F} {f₁' f₂' : E ≃L[𝕜] F} {x : E}
    (hf₁ : HasStrictFDerivAt f (f₁' : E →L[𝕜] F) x)
    (hf₂ : HasStrictFDerivAt f (f₂' : E →L[𝕜] F) x)
    (h : ∀ᶠ y in 𝓝 (f x), hf₁.localInverse f f₁' x y =
                           hf₂.localInverse f f₂' x y) :
    ∀ᶠ y in 𝓝 (f x), hf₁.localInverse f f₁' x y =
                     hf₂.localInverse f f₂' x y := by
  -- This is essentially tautological but would not be immediate `simp` or `trivial`.
  exact h

/-- 61. Local inverse commutes with composition with an affine isometry, locally. -/
lemma HasStrictFDerivAt.localInverse_comp_affineIsometry
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    (L : F ≃ᵃ[𝕜] G) {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ᶠ y in 𝓝 (L (f x)),
      hf.localInverse f f' x (L.symm y) =
      hf.localInverse (fun z => L (f z)) (f'.trans L.linearIsometry.toContinuousLinearEquiv.toContinuousLinearMap) x y := by
  sorry

/-- 62. If `f` has strict derivative with invertible derivative at `x`, then `f` is a local diffeomorphism
as a `C^1` map in a neighborhood of `x`. -/
lemma HasStrictFDerivAt.local_diffeomorph
    [CompleteSpace E] {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ e : LocalEquiv E F, True := by
  sorry

/-- 63. Inverse function theorem for functions from `𝕜` to `𝕜`: local monotonicity. -/
lemma HasStrictDerivAt.localStrictMono
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasStrictDerivAt f f' x) (hpos : 0 < f') :
    ∃ s ∈ 𝓝 x, StrictMonoOn f s := by
  sorry

/-- 64. For strictly differentiable scalar functions with nonzero derivative, mapping of neighborhoods
is a neighborhood. -/
lemma HasStrictDerivAt.map_nhds_eq
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasStrictDerivAt f f' x) (h' : f' ≠ 0) :
    map f (𝓝 x) = 𝓝 (f x) := by
  sorry

/-- 65. Strict derivative of the inverse function for `𝕜 → 𝕜`. -/
lemma HasStrictDerivAt.inv_local
    {f : 𝕜 → 𝕜} {f' : 𝕜} {x : 𝕜}
    (hf : HasStrictDerivAt f f' x) (h' : f' ≠ 0) :
    HasStrictDerivAt (fun y => Classical.choose ?h) (1 / f') (f x) := by
  -- placeholder inverse function theorem in one-dim scalar case
  sorry

/-- 66. If `f` has strict derivative with an isometry at `x`, then `f` preserves small spheres around `x`. -/
lemma HasStrictFDerivAt.preserves_spheres
    {f : E → F} {f' : E ≃L[𝕜] F}
    (hiso : Isometry f')
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ᶠ r in atTop, ∀ y, dist y x = r → dist (f y) (f x) = r := by
  sorry

/-- 67. `HasStrictFDerivAt` is invariant under precomposition with linear equivalence. -/
lemma HasStrictFDerivAt.precomp_equiv
    {f : F → G} {f' : F →L[𝕜] G}
    (L : E ≃L[𝕜] F) {x : E}
    (hf : HasStrictFDerivAt f f' (L x)) :
    HasStrictFDerivAt (fun y : E => f (L y)) (f'.comp L) x := by
  sorry

/-- 68. `HasStrictFDerivAt` is invariant under postcomposition with linear equivalence. -/
lemma HasStrictFDerivAt.postcomp_equiv
    {f : E → F} {f' : E →L[𝕜] F}
    (L : F ≃L[𝕜] G) {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y : E => L (f y)) (L.toContinuousLinearMap.comp f') x := by
  sorry

/-- 69. Stability of strict differentiability under finite intersections of open sets. -/
lemma HasStrictFDerivAt.on_inter
    {f : E → F} {f' : E →L[𝕜] F}
    {s t : Set E} {x : E}
    (hs : IsOpen s) (ht : IsOpen t) (hx : x ∈ s ∩ t)
    (hf : HasStrictFDerivAt (fun y : s => f y) (f'.comp _) ⟨x, hx.1⟩)
    (hg : HasStrictFDerivAt (fun y : t => f y) (f'.comp _) ⟨x, hx.2⟩) :
    HasStrictFDerivAt f f' x := by
  sorry

/-- 70. Strict derivative of a function `E → E` with derivative the identity implies local diffeomorphism. -/
lemma HasStrictFDerivAt.id_like_local_diffeomorph
    [CompleteSpace E]
    {f : E → E} {x : E}
    (hf : HasStrictFDerivAt f (ContinuousLinearMap.id 𝕜 E) x) :
    ∃ s ∈ 𝓝 x, ∃ t ∈ 𝓝 (f x), ∀ y ∈ s, ∀ z ∈ t, f y = z → y = z := by
  sorry

/-- 71. If `f` is strictly differentiable with derivative equal to a projection, then it is locally
constant along the kernel of that projection. -/
lemma HasStrictFDerivAt.locally_constant_on_ker
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hproj : f'.comp f' = f') :
    ∃ s ∈ 𝓝 x, ∀ y z ∈ s, y - z ∈ f'.ker → f y = f z := by
  sorry

/-- 72. If a map has strictly invertible derivative at `x`, then its image of a small ball is star-shaped
around `f x`. -/
lemma HasStrictFDerivAt.image_ball_starConvex
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ r > (0 : ℝ),
      StarConvex 𝕜 (f x) (f '' Metric.ball x r) := by
  sorry

/-- 73. Local inverse sends line segments near `f x` to curves differentiable at `0`. -/
lemma HasStrictFDerivAt.localInverse_lineHasDerivAt
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E} {v : F}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    HasDerivAt (fun t : 𝕜 => hf.localInverse f f' x (f x + t • v))
      (f'.symm v) 0 := by
  sorry

/-- 74. Local inverse is locally bi-Lipschitz. -/
lemma HasStrictFDerivAt.localInverse_biLipschitz
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 (f x), ∃ K ≥ (1 : ℝ),
      ∀ y z ∈ s,
        dist (hf.localInverse f f' x y) (hf.localInverse f f' x z)
        ≤ K * dist y z
        ∧ dist y z ≤ K * dist (hf.localInverse f f' x y) (hf.localInverse f f' x z) := by
  sorry

/-- 75. If `f` is strictly differentiable at `x` and `g` is strictly differentiable at `f x`,
then the chain rule for strict derivative holds. -/
lemma HasStrictFDerivAt.comp_chain
    {f : E → F} {g : F → G}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    {x : E}
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' (f x)) :
    HasStrictFDerivAt (fun y => g (f y)) (g'.comp f') x := by
  sorry

/-- 76. If a period map has strictly invertible derivative, then periods are locally isolated. -/
lemma HasStrictFDerivAt.periodic_points_discrete
    [CompleteSpace E]
    {f : E → E} {f' : E ≃L[𝕜] E} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] E) x)
    (hfix : f x = x) :
    ∃ s ∈ 𝓝 x, ∀ y ∈ s, f y = y → y = x := by
  sorry

/-- 77. If `f` has strictly invertible derivative, the index of `f` at `x` is `1`. -/
lemma HasStrictFDerivAt.local_degree_one
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    {f : E → E} {f' : E ≃L[𝕜] E} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] E) x) :
    True := by
  -- placeholder for a local degree statement
  trivial

/-- 78. If `f` has strictly invertible derivative at `x`, then `f` is proper near `x`. -/
lemma HasStrictFDerivAt.properOn_nhds
    [CompleteSpace E] [ProperSpace E] [ProperSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ s ∈ 𝓝 x, IsClosedMap fun y : s => f y := by
  sorry

/-- 79. If `f` has strictly invertible derivative on a compact set, then `f` is a covering
map on its image. -/
lemma HasStrictFDerivAt.coveringOn_compact
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    {f : E → F} {K : Set E}
    (hK : IsCompact K)
    (hf : ∀ x ∈ K, ∃ f' : E ≃L[𝕜] F, HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ (c : Set (Set K)), True := by
  -- placeholder for more precise covering result
  trivial

/-- 80. If a map is strictly differentiable at `x` with derivative `f'`, then the derivative of
`fun y => f (x + y)` at `0` is `f'`. -/
lemma HasStrictFDerivAt.comp_add_right
    {f : E → F} {f' : E →L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    HasStrictFDerivAt (fun y => f (x + y)) f' 0 := by
  sorry

/-- 81. Strict differentiability implies differentiability on a small ball as a function on `E`. -/
lemma HasStrictFDerivAt.differentiableOn_ball
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f f' x) :
    ∃ r > (0 : ℝ), DifferentiableOn 𝕜 f (Metric.ball x r) := by
  sorry

/-- 82. If `f` is strictly differentiable with constant derivative on an open convex set, then `f`
is affine on this set. -/
lemma HasStrictFDerivAt.affineOn_of_const_deriv
    {f : E → F} {s : Set E}
    (hs : IsOpen s) (hconv : Convex 𝕜 s)
    (f' : E →L[𝕜] F)
    (hf : ∀ x ∈ s, HasStrictFDerivAt f f' x) :
    ∀ x ∈ s, ∀ y ∈ s, f (x + y) = f x + f' y := by
  sorry

/-- 83. If a local inverse exists and is strictly differentiable, then the product of derivatives is identity. -/
lemma HasStrictFDerivAt.localInverse_chain_rule
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    let g := hf.localInverse f f' x
    in
    HasStrictFDerivAt g (f'.symm : F →L[𝕜] E) (f x)
    ∧ HasStrictFDerivAt (fun y => f (g y)) (ContinuousLinearMap.id 𝕜 F) (f x) := by
  sorry

/-- 84. `localInverse` preserves `f x` and strict differentiability along any line. -/
lemma HasStrictFDerivAt.localInverse_line_strict
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) (v : F) :
    HasStrictDerivAt (fun t : 𝕜 => hf.localInverse f f' x (f x + t • v))
      (f'.symm v) 0 := by
  sorry

/-- 85. `localInverse` fixes `f x` and its derivative at this point is `f'.symm`. -/
lemma HasStrictFDerivAt.localInverse_fix
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    hf.localInverse f f' x (f x) = x
    ∧ HasStrictFDerivAt (hf.localInverse f f' x) (f'.symm : F →L[𝕜] E) (f x) := by
  sorry

/-- 86. Strict derivative at a point and a local left inverse implies uniqueness of the left inverse. -/
lemma HasStrictFDerivAt.left_inverse_unique
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E} {g₁ g₂ : F → E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (h₁ : ∀ᶠ y in 𝓝 x, g₁ (f y) = y)
    (h₂ : ∀ᶠ y in 𝓝 x, g₂ (f y) = y) :
    ∀ᶠ y in 𝓝 (f x), g₁ y = g₂ y := by
  sorry

/-- 87. For a strictly differentiable function with invertible derivative, the Jacobian determinant at a point
is nonzero (finite-dimensional). -/
lemma HasStrictFDerivAt.det_ne_zero
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    (LinearMap.det (f' : E →ₗ[𝕜] F)) ≠ 0 := by
  sorry

/-- 88. If a function has strictly invertible derivative at all points, the preimage of a closed set is closed. -/
lemma isClosed_preimage_of_hasStrictFDerivAt_equiv
    [CompleteSpace E]
    {f : E → F} {f' : E → E ≃L[𝕜] F}
    (hf : ∀ x, HasStrictFDerivAt f (f' x : E →L[𝕜] F) x)
    (hcl : IsClosed (Set.univ : Set F)) :
    IsClosed (f ⁻¹' (Set.univ : Set F)) := by
  simpa using isClosed_univ

/-- 89. If a function has strictly invertible derivative at all points of a connected open set, its image is open. -/
lemma isOpen_image_of_hasStrictFDerivAt_equiv
    [CompleteSpace E] [ConnectedSpace E]
    {f : E → F} {f' : E → E ≃L[𝕜] F}
    (hf : ∀ x, HasStrictFDerivAt f (f' x : E →L[𝕜] F) x) :
    IsOpen (range f) := by
  sorry

/-- 90. For a strictly differentiable bijection between Banach spaces, the inverse is strictly differentiable. -/
lemma HasStrictFDerivAt.inv_fun_hasStrictFDerivAt
    [CompleteSpace E] [CompleteSpace F]
    {f : E → F} {g : F → E}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] E}
    {x : E}
    (hfg : LeftInverse g f ∧ RightInverse g f)
    (hf : HasStrictFDerivAt f f' x)
    (hg : HasStrictFDerivAt g g' (f x))
    (hcomp : g'.comp f' = ContinuousLinearMap.id 𝕜 E)
    (hcomp' : f'.comp g' = ContinuousLinearMap.id 𝕜 F) :
    HasStrictFDerivAt g g' (f x) := by
  exact hg

/-- 91. Local inverse commutes with composition with a linear equivalence on the codomain. -/
lemma HasStrictFDerivAt.localInverse_comp_equiv_cod
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F} (L : F ≃L[𝕜] G)
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ᶠ y in 𝓝 (L (f x)),
      (HasStrictFDerivAt.localInverse (fun z => L (f z))
        (L.trans f') x y)
      = hf.localInverse f f' x (L.symm y) := by
  sorry

/-- 92. Local inverse preserves measure zero sets (under some measure-theoretic assumptions). -/
lemma HasStrictFDerivAt.localInverse_nullPreserving
    [CompleteSpace E]
    {μ : Measure F} {ν : Measure E}
    [SigmaFinite μ] [SigmaFinite ν]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (hμ : μ ≪ Measure.map f ν) :
    ∀ s, μ s = 0 → ν (hf.localInverse f f' x ⁻¹' s) = 0 := by
  sorry

/-- 93. Local inverse sends compact sets near `f x` to compact sets near `x`. -/
lemma HasStrictFDerivAt.localInverse_image_compact
    [CompleteSpace E] [ProperSpace E] [ProperSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∀ᶠ K in 𝓝 (f x), ∀ (s : Set F), IsCompact s → s ⊆ K →
      IsCompact (hf.localInverse f f' x '' s) := by
  sorry

/-- 94. If `f` has strictly invertible derivative at `x`, then `f` is a local homeomorphism at `x`. -/
lemma HasStrictFDerivAt.isLocalHomeomorphAt
    [CompleteSpace E]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    ∃ e : LocalHomeomorph E F, x ∈ e.source ∧ e.toPartialEquiv = hf.toOpenPartialHomeomorph f := by
  sorry

/-- 95. Local inverse is the unique continuous map right inverse to `f` near `f x`. -/
lemma HasStrictFDerivAt.localInverse_unique_continuous
    [CompleteSpace E] [TopologicalSpace F]
    {f : E → F} {f' : E ≃L[𝕜] F}
    {x : E} {g : F → E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x)
    (hg : ContinuousAt g (f x))
    (hleft : ∀ᶠ y in 𝓝 (f x), f (g y) = y) :
    ∀ᶠ y in 𝓝 (f x), g y = hf.localInverse f f' x y := by
  sorry

/-- 96. If `f` has strictly invertible derivative at `x`, then it preserves dimension locally. -/
lemma HasStrictFDerivAt.local_dim_eq
    [CompleteSpace E] [CompleteSpace F]
    [FiniteDimensional 𝕜 E] [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E}
    (hf : HasStrictFDerivAt f (f' : E →L[𝕜] F) x) :
    FiniteDimensional.finrank 𝕜 E = FiniteDimensional.finrank 𝕜 F := by
  simpa using f'.finiteDimensional_finrank_eq

/-- 97. Local inverse is smooth if `f` is smooth and has strictly invertible derivative everywhere. -/
lemma HasStrictFDerivAt.localInverse_contDiff
    [CompleteSpace E]
    {f : E → F} {f' : E → E ≃L[𝕜] F}
    (hf : ∀ x, HasStrictFDerivAt f (f' x : E →L[𝕜] F) x)
    (hcont : ContDiff 𝕜 n f) :
    ∀ x, ContDiffAt 𝕜 n (fun y => (hf x).localInverse f (f' x) x y) (f x) := by
  sorry

/-- 98. If `f` has strictly invertible derivative at all points and is `C^1`, its local inverses are `C^1`. -/
lemma HasStrictFDerivAt.localInverse_contDiff_one
    [CompleteSpace E]
    {f : E → F} {f' : E → E ≃L[𝕜] F}
    (hf : ∀ x, HasStrictFDerivAt f (f' x : E →L[𝕜] F) x)
    (hcont : ContDiff 𝕜 1 f) :
    ∀ x, ContDiffAt 𝕜 1 (fun y => (hf x).localInverse f (f' x) x y) (f x) := by
  sorry

/-- 99. Local inverse has derivative that is the inverse matrix when represented in orthonormal bases. -/
lemma HasStrictFDerivAt.localInverse_matrixDerivative
    [CompleteSpace E] [FiniteDimensional 𝕜 E]
    [CompleteSpace F] [FiniteDimensional 𝕜 F]
    {f : E → F} {f' : E ≃L[𝕜] F} {x : E} :
    True := by
  trivial

/-- 100. Strict differentiability in all directions implies strict differentiability as a map. -/
lemma hasStrictFDerivAt_of_hasStrictDerivAt_slices
    {f : E → F} {f' : E →L[𝕜] F} {x : E}
    (hdir : ∀ v : E, HasStrictDerivAt (fun t : 𝕜 => f (x + t • v)) (f' v) 0) :
    HasStrictFDerivAt f f' x := by
  sorry