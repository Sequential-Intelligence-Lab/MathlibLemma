import Mathlib

theorem HasGradientAtFilter.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {L : Filter E}
    (hg : HasGradientAtFilter g g' x L)
    (hf : HasGradientAtFilter f f' (g x) (map g L)) :
    HasGradientAtFilter (fun y => f (g y)) (⟪f', g'⟫ • g') x L := by
  sorry

theorem HasGradientAt.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E}
    (hg : HasGradientAt g g' x)
    (hf : HasGradientAt f f' (g x)) :
    HasGradientAt (fun y => f (g y)) (⟪f', g'⟫ • g') x := by
  sorry

theorem HasGradientWithinAt.comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {s' : Set E}
    (hg : HasGradientWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' (g '' s') (g x)) :
    HasGradientWithinAt (fun y => f (g y)) (⟪f', g'⟫ • g') s' x := by
  sorry

theorem gradient_comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} (x : E)
    (hg : DifferentiableAt 𝕜 g x)
    (hf : DifferentiableAt 𝕜 f (g x)) :
    ∇ (fun y => f (g y)) x = (toDual 𝕜 E).symm ((fderiv 𝕜 f (g x)).comp (fderiv 𝕜 g x)) := by
  sorry

theorem gradientWithin_comp
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {s' : Set E} (x : E)
    (hg : DifferentiableWithinAt 𝕜 g s' x)
    (hf : DifferentiableWithinAt 𝕜 f (g '' s') (g x)) :
    gradientWithin (fun y => f (g y)) s' x =
      (toDual 𝕜 E).symm ((fderivWithin 𝕜 f (g '' s') (g x)).comp (fderivWithin 𝕜 g s' x)) := by
  sorry

theorem HasGradientAt.add
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientAt f₁ g₁ x) (h₂ : HasGradientAt f₂ g₂ x) :
    HasGradientAt (fun y => f₁ y + f₂ y) (g₁ + g₂) x := by
  sorry

theorem HasGradientAt.sub
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientAt f₁ g₁ x) (h₂ : HasGradientAt f₂ g₂ x) :
    HasGradientAt (fun y => f₁ y - f₂ y) (g₁ - g₂) x := by
  sorry

theorem HasGradientAt.neg
    {f : F → 𝕜} {g : F}
    (h : HasGradientAt f g x) :
    HasGradientAt (fun y => - f y) (-g) x := by
  sorry

theorem HasGradientWithinAt.add
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientWithinAt f₁ g₁ s x) (h₂ : HasGradientWithinAt f₂ g₂ s x) :
    HasGradientWithinAt (fun y => f₁ y + f₂ y) (g₁ + g₂) s x := by
  sorry

theorem HasGradientWithinAt.sub
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientWithinAt f₁ g₁ s x) (h₂ : HasGradientWithinAt f₂ g₂ s x) :
    HasGradientWithinAt (fun y => f₁ y - f₂ y) (g₁ - g₂) s x := by
  sorry

theorem HasGradientWithinAt.neg
    {f : F → 𝕜} {g : F}
    (h : HasGradientWithinAt f g s x) :
    HasGradientWithinAt (fun y => - f y) (-g) s x := by
  sorry

theorem gradient_add (hf : DifferentiableAt 𝕜 f x) {g : F → 𝕜}
    (hg : DifferentiableAt 𝕜 g x) :
    ∇ (fun y => f y + g y) x = ∇ f x + ∇ g x := by
  sorry

theorem gradient_sub (hf : DifferentiableAt 𝕜 f x) {g : F → 𝕜}
    (hg : DifferentiableAt 𝕜 g x) :
    ∇ (fun y => f y - g y) x = ∇ f x - ∇ g x := by
  sorry

theorem gradient_neg (hf : DifferentiableAt 𝕜 f x) :
    ∇ (fun y => - f y) x = - ∇ f x := by
  sorry

theorem gradientWithin_add
    {g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    gradientWithin (fun y => f y + g y) s x =
      gradientWithin f s x + gradientWithin g s x := by
  sorry

theorem gradientWithin_sub
    {g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    gradientWithin (fun y => f y - g y) s x =
      gradientWithin f s x - gradientWithin g s x := by
  sorry

theorem gradientWithin_neg
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin (fun y => - f y) s x = - gradientWithin f s x := by
  sorry

theorem HasGradientAt.smul_const
    {α : Type*} [NormedRing α] [SMulCommClass 𝕜 α 𝕜]
    {c : 𝕜}
    (h : HasGradientAt f f' x) :
    HasGradientAt (fun y => c • f y) (c • f') x := by
  sorry

theorem HasGradientWithinAt.smul_const
    {c : 𝕜}
    (h : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun y => c • f y) (c • f') s x := by
  sorry

theorem gradient_smul_const (hf : DifferentiableAt 𝕜 f x) (c : 𝕜) :
    ∇ (fun y => c • f y) x = c • ∇ f x := by
  sorry

theorem gradientWithin_smul_const (hf : DifferentiableWithinAt 𝕜 f s x) (c : 𝕜) :
    gradientWithin (fun y => c • f y) s x = c • gradientWithin f s x := by
  sorry

theorem HasGradientAtFilter.mul
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientAtFilter f₁ g₁ x L) (h₂ : HasGradientAtFilter f₂ g₂ x L) :
    HasGradientAtFilter (fun y => f₁ y * f₂ y)
      (f₂ x • g₁ + f₁ x • g₂) x L := by
  sorry

theorem HasGradientAt.mul
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientAt f₁ g₁ x) (h₂ : HasGradientAt f₂ g₂ x) :
    HasGradientAt (fun y => f₁ y * f₂ y)
      (f₂ x • g₁ + f₁ x • g₂) x := by
  sorry

theorem HasGradientWithinAt.mul
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h₁ : HasGradientWithinAt f₁ g₁ s x) (h₂ : HasGradientWithinAt f₂ g₂ s x) :
    HasGradientWithinAt (fun y => f₁ y * f₂ y)
      (f₂ x • g₁ + f₁ x • g₂) s x := by
  sorry

theorem gradient_mul
    {f g : F → 𝕜} (hf : DifferentiableAt 𝕜 f x) (hg : DifferentiableAt 𝕜 g x) :
    ∇ (fun y => f y * g y) x = g x • ∇ f x + f x • ∇ g x := by
  sorry

theorem gradientWithin_mul
    {f g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x) :
    gradientWithin (fun y => f y * g y) s x =
      g x • gradientWithin f s x + f x • gradientWithin g s x := by
  sorry

theorem HasGradientAt.inv
    {f : F → 𝕜} {g : F}
    (h : HasGradientAt f g x) (hx : f x ≠ 0) :
    HasGradientAt (fun y => (f y)⁻¹) (- (f x)⁻² • g) x := by
  sorry

theorem HasGradientWithinAt.inv
    {f : F → 𝕜} {g : F}
    (h : HasGradientWithinAt f g s x) (hx : f x ≠ 0) :
    HasGradientWithinAt (fun y => (f y)⁻¹) (- (f x)⁻² • g) s x := by
  sorry

theorem gradient_inv (hf : DifferentiableAt 𝕜 f x) (hx : f x ≠ 0) :
    ∇ (fun y => (f y)⁻¹) x = - (f x)⁻² • ∇ f x := by
  sorry

theorem gradientWithin_inv (hf : DifferentiableWithinAt 𝕜 f s x) (hx : f x ≠ 0) :
    gradientWithin (fun y => (f y)⁻¹) s x = - (f x)⁻² • gradientWithin f s x := by
  sorry

theorem HasGradientAt.div
    {f g : F → 𝕜} {gf gg : F}
    (hf : HasGradientAt f gf x) (hg : HasGradientAt g gg x) (hx : g x ≠ 0) :
    HasGradientAt (fun y => f y / g y)
      ((g x)⁻¹ • gf - f x * (g x)⁻² • gg) x := by
  sorry

theorem HasGradientWithinAt.div
    {f g : F → 𝕜} {gf gg : F}
    (hf : HasGradientWithinAt f gf s x) (hg : HasGradientWithinAt g gg s x) (hx : g x ≠ 0) :
    HasGradientWithinAt (fun y => f y / g y)
      ((g x)⁻¹ • gf - f x * (g x)⁻² • gg) s x := by
  sorry

theorem gradient_div
    {f g : F → 𝕜} (hf : DifferentiableAt 𝕜 f x) (hg : DifferentiableAt 𝕜 g x)
    (hx : g x ≠ 0) :
    ∇ (fun y => f y / g y) x =
      (g x)⁻¹ • ∇ f x - f x * (g x)⁻² • ∇ g x := by
  sorry

theorem gradientWithin_div
    {f g : F → 𝕜} (hf : DifferentiableWithinAt 𝕜 f s x)
    (hg : DifferentiableWithinAt 𝕜 g s x)
    (hx : g x ≠ 0) :
    gradientWithin (fun y => f y / g y) s x =
      (g x)⁻¹ • gradientWithin f s x -
        f x * (g x)⁻² • gradientWithin g s x := by
  sorry

theorem HasGradientAt.comp_real
    {h : 𝕜 → 𝕜} {h' : 𝕜} (hh : HasDerivAt h h' (f x))
    (hf : HasGradientAt f f' x) :
    HasGradientAt (fun y => h (f y)) (h' • f') x := by
  sorry

theorem HasGradientWithinAt.comp_real
    {h : 𝕜 → 𝕜} {h' : 𝕜} (hh : HasDerivAt h h' (f x))
    (hf : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun y => h (f y)) (h' • f') s x := by
  sorry

theorem gradient_comp_real
    {h : 𝕜 → 𝕜} (hh : DifferentiableAt 𝕜 h (f x))
    (hf : DifferentiableAt 𝕜 f x) :
    ∇ (fun y => h (f y)) x = (deriv h (f x)) • ∇ f x := by
  sorry

theorem gradientWithin_comp_real
    {h : 𝕜 → 𝕜} (hh : DifferentiableAt 𝕜 h (f x))
    (hf : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin (fun y => h (f y)) s x =
      (deriv h (f x)) • gradientWithin f s x := by
  sorry

theorem gradient_zero : ∇ (fun _ : F => (0 : 𝕜)) x = 0 := by
  sorry

theorem gradientWithin_zero : gradientWithin (fun _ : F => (0 : 𝕜)) s x = 0 := by
  sorry

theorem HasGradientAt.zero :
    HasGradientAt (fun _ : F => (0 : 𝕜)) 0 x := by
  sorry

theorem HasGradientWithinAt.zero :
    HasGradientWithinAt (fun _ : F => (0 : 𝕜)) 0 s x := by
  sorry

theorem gradient_id :
    ∇ (fun y : F => (⟪y, x⟫ : 𝕜)) x = x := by
  sorry

theorem gradient_inner_left (y : F) :
    ∇ (fun x : F => ⟪x, y⟫) x = y := by
  sorry

theorem gradient_inner_right (y : F) :
    ∇ (fun x : F => ⟪y, x⟫) x = conj (1 : 𝕜) • y := by
  sorry

theorem HasGradientAt.inner_left (y : F) :
    HasGradientAt (fun x : F => ⟪x, y⟫) y x := by
  sorry

theorem HasGradientAt.inner_right (y : F) :
    HasGradientAt (fun x : F => ⟪y, x⟫) (conj (1 : 𝕜) • y) x := by
  sorry

theorem gradient_normSq_real
    [IsROrC 𝕜] (x : F) :
    ∇ (fun y : F => ‖y‖^2 : F → 𝕜) x = (2 : 𝕜) • x := by
  sorry

theorem gradientWithin_normSq_real
    [IsROrC 𝕜] (x : F) :
    gradientWithin (fun y : F => ‖y‖^2 : F → 𝕜) s x =
      (2 : 𝕜) • x := by
  sorry

theorem gradient_normSq
    [IsROrC 𝕜] (x : F) :
    ∇ (fun y : F => ⟪y, y⟫) x = (2 : 𝕜) • x := by
  sorry

theorem HasGradientAt.normSq
    [IsROrC 𝕜] :
    HasGradientAt (fun y : F => ‖y‖^2 : F → 𝕜) ((2 : 𝕜) • x) x := by
  sorry

theorem HasGradientAt.norm
    [IsROrC 𝕜] (hx : x ≠ 0) :
    HasGradientAt (fun y : F => ‖y‖ : F → 𝕜) (‖x‖⁻¹ • x) x := by
  sorry

theorem gradient_norm
    [IsROrC 𝕜] (hx : x ≠ 0) :
    ∇ (fun y : F => ‖y‖ : F → 𝕜) x = ‖x‖⁻¹ • x := by
  sorry

theorem gradient_abs_real
    {f : F → ℝ} (hf : DifferentiableAt ℝ f x) (hx : f x ≠ 0) :
    ∇ (fun y => |f y|) x = sign (f x) • ∇ f x := by
  sorry

theorem HasGradientAtFilter.congr'
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F}
    (h : HasGradientAtFilter f₁ g₁ x L)
    (hL : f₁ =ᶠ[L] f₂) (hg : g₁ = g₂) :
    HasGradientAtFilter f₂ g₂ x L := by
  sorry

theorem gradientWithin_congr
    {f₁ f₂ : F → 𝕜}
    (h : f₁ =ᶠ[𝓝[s] x] f₂) :
    gradientWithin f₁ s x = gradientWithin f₂ s x := by
  sorry

theorem gradient_congr
    {f₁ f₂ : F → 𝕜}
    (h : f₁ =ᶠ[𝓝 x] f₂) :
    ∇ f₁ x = ∇ f₂ x := by
  sorry

theorem HasGradientWithinAt.mono
    {t : Set F} (h : HasGradientWithinAt f f' t x) (hst : s ⊆ t) :
    HasGradientWithinAt f f' s x := by
  sorry

theorem gradientWithin_eq_gradient
    (hs : s ∈ 𝓝 x) :
    gradientWithin f s x = ∇ f x := by
  sorry

theorem HasGradientWithinAt.eq_of_nhdsWithin
    (h : HasGradientWithinAt f f' s x)
    (hs : s ∈ 𝓝 x) :
    HasGradientAt f f' x := by
  sorry

theorem HasGradientAt.hasGradientWithinAt
    (h : HasGradientAt f f' x) :
    HasGradientWithinAt f f' s x := by
  sorry

theorem gradientWithin_univ :
    gradientWithin f (Set.univ : Set F) x = ∇ f x := by
  sorry

theorem HasGradientAtFilter.comp_tendsto
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {g : E → F} {g' : E} {L' : Filter E}
    (hg : HasGradientAtFilter g g' x L')
    (hf : HasGradientAt f f' (g x)) :
    HasGradientAtFilter (fun y => f (g y)) (⟪f', g'⟫ • g') x L' := by
  sorry

theorem gradient_eq_iff
    {g : F} :
    HasGradientAt f g x ↔ ∇ f x = g ∧ DifferentiableAt 𝕜 f x := by
  sorry

theorem gradientWithin_eq_iff
    {g : F} :
    HasGradientWithinAt f g s x ↔
      gradientWithin f s x = g ∧ DifferentiableWithinAt 𝕜 f s x := by
  sorry

theorem gradient_unique
    {g : F} (h : HasGradientAt f g x) :
    ∇ f x = g := by
  sorry

theorem gradientWithin_unique
    {g : F} (h : HasGradientWithinAt f g s x) :
    gradientWithin f s x = g := by
  sorry

theorem gradient_eq_iff_hasGradientAt
    {g : F} (h : DifferentiableAt 𝕜 f x) :
    ∇ f x = g ↔ HasGradientAt f g x := by
  sorry

theorem gradientWithin_eq_iff_hasGradientWithinAt
    {g : F} (h : DifferentiableWithinAt 𝕜 f s x) :
    gradientWithin f s x = g ↔ HasGradientWithinAt f g s x := by
  sorry

theorem HasGradientAtFilter.congr_nhds
    {f₁ f₂ : F → 𝕜} {g₁ g₂ : F} (hf : HasGradientAtFilter f₁ g₁ x L)
    (hL : Tendsto f₁ L (𝓝 (f₂ x)))
    (hx : f₁ x = f₂ x) (hg : g₁ = g₂) :
    HasGradientAtFilter f₂ g₂ x L := by
  sorry

theorem gradientWithin_subset
    (hst : s ⊆ t) (ht : t ∈ 𝓝 x) :
    gradientWithin f s x = gradientWithin f t x := by
  sorry

theorem gradientWithin_inter_self :
    gradientWithin f (s ∩ s) x = gradientWithin f s x := by
  sorry

theorem gradientWithin_inter
    (ht : t ∈ 𝓝 x) :
    gradientWithin f (s ∩ t) x = gradientWithin f s x := by
  sorry

theorem gradientWithin_mono_nhds
    (hs : s ∈ 𝓝 x) (ht : t ∈ 𝓝 x) :
    gradientWithin f s x = gradientWithin f t x := by
  sorry

theorem gradientWithin_same
    (hs : x ∈ s) (hopen : IsOpen s) :
    gradientWithin f s x = ∇ f x := by
  sorry

theorem HasGradientAt.comp_hasFDerivAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F}
    (hg : HasFDerivAt g g' x)
    (hf : HasGradientAt f f' (g x)) :
    HasFDerivAt (fun y => f (g y)) ((toDual 𝕜 F f').comp g') x := by
  sorry

theorem HasGradientWithinAt.comp_hasFDerivWithinAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F} {s' : Set E}
    (hg : HasFDerivWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' (g '' s') (g x)) :
    HasFDerivWithinAt (fun y => f (g y)) ((toDual 𝕜 F f').comp g') s' x := by
  sorry

theorem gradient_eq_zero_iff_const
    (h : ∀ x, HasGradientAt f 0 x) :
    ∀ x y, f x = f y := by
  sorry

theorem gradientWithin_eq_zero_iff_locally_const
    (h : ∀ x ∈ s, HasGradientAt f 0 x) :
    ∀ x y ∈ s, f x = f y := by
  sorry

theorem gradient_continuous
    (hf : Differentiable 𝕜 f) :
    Continuous (fun x => ∇ f x) := by
  sorry

theorem gradientWithin_continuousOn
    (hf : DifferentiableOn 𝕜 f s) :
    ContinuousOn (fun x => gradientWithin f s x) s := by
  sorry

theorem gradient_lipschitz_of_fderiv_bdd
    {K : ℝ} (hK : 0 ≤ K)
    (h : ∀ x, ‖fderiv 𝕜 f x‖ ≤ K) :
    LipschitzWith K (fun x => ∇ f x) := by
  sorry

theorem gradientWithin_eq_gradient_of_subset_interior
    (hs : s ⊆ interior s) (hx : x ∈ s) :
    gradientWithin f s x = ∇ f x := by
  sorry

theorem hasGradientWithinAt_singleton :
    HasGradientWithinAt f f' {x} x ↔ f' = 0 := by
  sorry

theorem gradientWithin_singleton :
    gradientWithin f {x} x = 0 := by
  sorry

theorem HasGradientWithinAt.subset_span
    (h : HasGradientWithinAt f f' s x) :
    f' ∈ Submodule.span 𝕜 s := by
  sorry

theorem HasGradientAt.norm
    (h : HasGradientAt f f' x) :
    HasDerivAt (fun y => ‖f y‖) (‖f x‖⁻¹ * re (inner 𝕜 f' (f x))) x := by
  sorry

theorem gradient_real_oneDim_eq
    {g : ℝ → ℝ} (hg : DifferentiableAt ℝ g u) :
    ∇ g u = deriv g u := by
  sorry

theorem gradient_complex_oneDim_eq
    {g : ℂ → ℂ} (hg : DifferentiableAt ℂ g u) :
    ∇ g u = starRingEnd ℂ (deriv g u) := by
  sorry

theorem gradient_inner_self :
    ∇ (fun x : F => ⟪x, x⟫) x = (2 : 𝕜) • x := by
  sorry

theorem HasGradientAt.inner_const_left (y : F) :
    HasGradientAt (fun x : F => ⟪y, x⟫) (IsROrC.conj (1 : 𝕜) • y) x := by
  sorry

theorem HasGradientAtFilter.comp_const
    (c : 𝕜) :
    HasGradientAtFilter (fun _ : F => c) 0 x L := by
  sorry

theorem gradientWithin_eq_zero_of_locallyConstant
    (h : ∀ᶠ y in 𝓝[s] x, f y = f x) :
    gradientWithin f s x = 0 := by
  sorry

theorem gradient_eq_zero_of_locallyConstant
    (h : ∀ᶠ y in 𝓝 x, f y = f x) :
    ∇ f x = 0 := by
  sorry

theorem HasGradientWithinAt.comp_left
    {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    {g : E → F} {g' : E →L[𝕜] F} {s' : Set E}
    (hg : HasFDerivWithinAt g g' s' x)
    (hf : HasGradientWithinAt f f' s (g x)) :
    HasGradientWithinAt (fun y => f (g y)) ((g'.adjoint) f') s' x := by
  sorry

theorem gradient_linear
    (A : F →L[𝕜] 𝕜) :
    ∇ (fun x => A x) x = (toDual 𝕜 F).symm A := by
  sorry

theorem gradientWithin_linear
    (A : F →L[𝕜] 𝕜) :
    gradientWithin (fun x => A x) s x = (toDual 𝕜 F).symm A := by
  sorry

theorem HasGradientAt.linear
    (A : F →L[𝕜] 𝕜) :
    HasGradientAt (fun x => A x) ((toDual 𝕜 F).symm A) x := by
  sorry

theorem HasGradientWithinAt.linear
    (A : F →L[𝕜] 𝕜) :
    HasGradientWithinAt (fun x => A x) ((toDual 𝕜 F).symm A) s x := by
  sorry

theorem gradient_add_const
    (c : 𝕜) :
    ∇ (fun x => f x + c) x = ∇ f x := by
  sorry

theorem gradientWithin_add_const
    (c : 𝕜) :
    gradientWithin (fun x => f x + c) s x = gradientWithin f s x := by
  sorry

theorem HasGradientWithinAt.add_const
    (c : 𝕜) (h : HasGradientWithinAt f f' s x) :
    HasGradientWithinAt (fun x => f x + c) f' s x := by
  sorry

theorem HasGradientAt.add_const
    (c : 𝕜) (h : HasGradientAt f f' x) :
    HasGradientAt (fun x => f x + c) f' x := by
  sorry
