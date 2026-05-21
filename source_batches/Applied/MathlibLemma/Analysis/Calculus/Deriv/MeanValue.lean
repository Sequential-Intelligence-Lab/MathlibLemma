import Mathlib

lemma exists_deriv_eq_slope_closedInterval {f : ℝ → ℝ} {a b : ℝ}
    (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Icc a b, deriv f c = (f b - f a) / (b - a + 1) := by
  sorry

lemma exists_derivWithin_eq_slope_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b) (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b, derivWithin f (Set.Icc a b) c = (f b - f a) / (b - a) := by
  sorry

lemma exists_hasDerivWithinAt_eq_slope_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b) (hf : ContinuousOn f (Set.Icc a b))
    (hfd : ∀ x ∈ Set.Ioo a b, HasDerivWithinAt f (deriv f x) (Set.Icc a b) x) :
    ∃ c ∈ Set.Ioo a b, derivWithin f (Set.Icc a b) c = (f b - f a) / (b - a) := by
  sorry

lemma exists_ratio_derivWithin_eq_ratio_slope_Icc {f g : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b))
    (hg : ContinuousOn g (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hgd : DifferentiableOn ℝ g (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b,
      (g b - g a) * derivWithin f (Set.Icc a b) c =
        (f b - f a) * derivWithin g (Set.Icc a b) c := by
  sorry

lemma exists_hasDerivAt_eq_slope_endpoint_strict {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : ∀ x ∈ Set.Ioo a b, HasDerivAt f (deriv f x) x)
    (hstrict : ∀ x ∈ Set.Ioo a b, deriv f x ≠ (f b - f a) / (b - a)) :
    False := by
  sorry

lemma exists_localExtrema_of_deriv_sign_change {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hpos : ∀ x ∈ Set.Ioo a ((a+b)/2), 0 < deriv f x)
    (hneg : ∀ x ∈ Set.Ioo ((a+b)/2) b, deriv f x < 0) :
    ∃ c ∈ Set.Ioo a b, IsLocalMax f c := by
  sorry

lemma deriv_eq_zero_of_const_on_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hconst : ∀ x ∈ Set.Icc a b, f x = f a)
    (hfd : DifferentiableOn ℝ f (Set.Icc a b)) :
    ∀ x ∈ Set.Icc a b, deriv f x = 0 := by
  sorry

lemma deriv_nonneg_of_monotoneOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hmono : MonotoneOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), 0 ≤ deriv f x := by
  sorry

lemma deriv_nonpos_of_antitoneOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hmono : AntitoneOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), deriv f x ≤ 0 := by
  sorry

lemma deriv_eq_zero_ae_of_constantOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hconst : ∀ᵐ x ∂(Filter.restrict (Set.Icc a b) Filter.volume), f x = f a)
    (hfd : DifferentiableOn ℝ f (Set.Icc a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), deriv f x = 0 := by
  sorry

lemma exists_hasDerivAt_eq_slope_interior {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : ∀ x ∈ Set.Icc a b, HasDerivAt f (deriv f x) x) :
    ∃ c ∈ Set.Ioo a b, deriv f c = (f b - f a) / (b - a) := by
  sorry

lemma exists_derivWithin_eq_slope_Icc_of_hasDerivWithinAt {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hf : ContinuousOn f (Set.Icc a b))
    (hf' : ∀ x ∈ Set.Icc a b, HasDerivWithinAt f (derivWithin f (Set.Icc a b) x) (Set.Icc a b) x) :
    ∃ c ∈ Set.Ioo a b, derivWithin f (Set.Icc a b) c = (f b - f a) / (b - a) := by
  sorry

lemma deriv_eq_slope_iff_linearOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b) :
    (∀ x ∈ Set.Ioo a b, deriv f x = (f b - f a) / (b - a)) ↔
      ∀ x ∈ Set.Icc a b, f x = f a + (x - a) * (f b - f a) / (b - a) := by
  sorry

lemma derivWithin_eq_zero_of_localExtrema_Icc {f : ℝ → ℝ} {a b x : ℝ}
    (hx : x ∈ Set.Icc a b)
    (hxf : IsLocalMaxOn f (Set.Icc a b) x)
    (hfd : HasDerivWithinAt f (derivWithin f (Set.Icc a b) x) (Set.Icc a b) x) :
    derivWithin f (Set.Icc a b) x = 0 := by
  sorry

lemma exists_cIn_Icc_with_deriv_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
  sorry

lemma exists_cIn_Ioc_with_deriv_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioc a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioc a b, deriv f c = 0 := by
  sorry

lemma exists_cIn_Ioc_with_hasDerivAt_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioc a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioc a b, HasDerivAt f 0 c := by
  sorry

lemma exists_cIn_Icc_with_derivWithin_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Icc a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Icc a b, derivWithin f (Set.Icc a b) c = 0 := by
  sorry

lemma exists_cIn_interior_with_deriv_eq_zero {f : ℝ → ℝ} {a b : ℝ}
    (hsub : Set.Icc a b ⊆ Set.univ)
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Icc a b))
    (hneq : f a = f b) (hab : a < b) :
    ∃ c ∈ Set.Ioo a b, deriv f c = 0 := by
  sorry

lemma monotoneOn_of_deriv_nonneg_closure {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hf' : ∀ x ∈ Set.Ioo a b, 0 ≤ deriv f x) :
    MonotoneOn f (Set.Icc a b) := by
  sorry

lemma antitoneOn_of_deriv_nonpos_closure {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hf' : ∀ x ∈ Set.Ioo a b, deriv f x ≤ 0) :
    AntitoneOn f (Set.Icc a b) := by
  sorry

lemma strictMonoOn_of_deriv_pos_closure {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hf' : ∀ x ∈ Set.Ioo a b, 0 < deriv f x) :
    StrictMonoOn f (Set.Icc a b) := by
  sorry

lemma strictAntiOn_of_deriv_neg_closure {f : ℝ → ℝ} {a b : ℝ}
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hf' : ∀ x ∈ Set.Ioo a b, deriv f x < 0) :
    StrictAntiOn f (Set.Icc a b) := by
  sorry

lemma deriv_pos_of_strictMonoOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hmono : StrictMonoOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), 0 ≤ deriv f x := by
  sorry

lemma deriv_neg_of_strictAntiOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hmono : StrictAntiOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), deriv f x ≤ 0 := by
  sorry

lemma convexOn_of_deriv_mono_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hmono : MonotoneOn (fun x ↦ deriv f x) (Set.Ioo a b)) :
    ConvexOn ℝ (Set.Icc a b) f := by
  sorry

lemma concaveOn_of_deriv_anti_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hmono : AntitoneOn (fun x ↦ deriv f x) (Set.Ioo a b)) :
    ConcaveOn ℝ (Set.Icc a b) f := by
  sorry

lemma convexOn_of_derivWithin_mono {f : ℝ → ℝ} {a b : ℝ}
    (hf : ContinuousOn f (Set.Icc a b))
    (hf' : ∀ x ∈ Set.Ioo a b,
      HasDerivWithinAt f (derivWithin f (Set.Icc a b) x) (Set.Icc a b) x)
    (hmono : MonotoneOn (fun x ↦ derivWithin f (Set.Icc a b) x) (Set.Ioo a b)) :
    ConvexOn ℝ (Set.Icc a b) f := by
  sorry

lemma concaveOn_of_derivWithin_anti {f : ℝ → ℝ} {a b : ℝ}
    (hf : ContinuousOn f (Set.Icc a b))
    (hf' : ∀ x ∈ Set.Ioo a b,
      HasDerivWithinAt f (derivWithin f (Set.Icc a b) x) (Set.Icc a b) x)
    (hmono : AntitoneOn (fun x ↦ derivWithin f (Set.Icc a b) x) (Set.Ioo a b)) :
    ConcaveOn ℝ (Set.Icc a b) f := by
  sorry

lemma deriv_nonneg_on_segment_of_convexOn {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {x y : ℝ} {f : ℝ → ℝ} (hf : ConvexOn ℝ (Set.Icc x y) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo x y)) :
    ∀ z ∈ Set.Ioo x y, 0 ≤ deriv f z := by
  sorry

lemma deriv_nonpos_on_segment_of_concaveOn {f : ℝ → ℝ} {x y : ℝ}
    (hf : ConcaveOn ℝ (Set.Icc x y) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo x y)) :
    ∀ z ∈ Set.Ioo x y, deriv f z ≤ 0 := by
  sorry

lemma LipschitzOnWith_of_deriv_bdd {f : ℝ → ℝ} {C a b : ℝ}
    (hC : 0 ≤ C)
    (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hbound : ∀ x ∈ Set.Ioo a b, ‖deriv f x‖ ≤ C) :
    LipschitzOnWith C f (Set.Icc a b) := by
  sorry

lemma deriv_bdd_of_LipschitzOnWith {f : ℝ → ℝ} {C a b : ℝ}
    (hC : 0 ≤ C)
    (hf : LipschitzOnWith C f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, ‖deriv f x‖ ≤ C := by
  sorry

lemma derivative_bound_integral_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a ≤ b)
    (hf : IntervalIntegrable (fun x => deriv f x) Filter.volume a b)
    (hC : ∀ x ∈ Set.Icc a b, ‖deriv f x‖ ≤ 1) :
    ‖f b - f a‖ ≤ b - a := by
  sorry

lemma deriv_mul_eq_zero_of_localExtrema {f : ℝ → ℝ} {x : ℝ}
    (hmax : IsLocalMax f x ∨ IsLocalMin f x)
    (hfd : HasDerivAt f (deriv f x) x) :
    deriv f x = 0 := by
  sorry

lemma derivWithin_eq_zero_of_localMaxOn {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hmax : IsLocalMaxOn f s x)
    (hx : x ∈ s)
    (hfd : HasDerivWithinAt f (derivWithin f s x) s x) :
    derivWithin f s x = 0 := by
  sorry

lemma derivWithin_eq_zero_of_localMinOn {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hmin : IsLocalMinOn f s x)
    (hx : x ∈ s)
    (hfd : HasDerivWithinAt f (derivWithin f s x) s x) :
    derivWithin f s x = 0 := by
  sorry

lemma hasDerivAt_eq_zero_of_const_nhd {f : ℝ → ℝ} {x : ℝ}
    (hconst : ∀ᶠ y in 𝓝 x, f y = f x) :
    HasDerivAt f 0 x := by
  sorry

lemma hasDerivAt_eq_zero_of_const_on_open {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hs : IsOpen s) (hx : x ∈ s) (hconst : ∀ y ∈ s, f y = f x) :
    HasDerivAt f 0 x := by
  sorry

lemma deriv_eq_zero_of_const_on_open {f : ℝ → ℝ} {s : Set ℝ}
    (hs : IsOpen s) (hconst : ∀ x ∈ s, ∀ y ∈ s, f x = f y) :
    ∀ x ∈ s, deriv f x = 0 := by
  sorry

lemma deriv_comp_affine {f : ℝ → ℝ} {a b x : ℝ}
    (hfd : HasDerivAt f (deriv f (a * x + b)) (a * x + b)) :
    HasDerivAt (fun t => f (a * t + b)) (a * deriv f (a * x + b)) x := by
  sorry

lemma deriv_affine_comp {f : ℝ → ℝ} {a b x : ℝ}
    (hfd : HasDerivAt f (deriv f x) x) :
    HasDerivAt (fun t => a * f t + b) (a * deriv f x) x := by
  sorry

lemma derivWithin_comp_affine {f : ℝ → ℝ} {s : Set ℝ} {a b x : ℝ}
    (hfd : HasDerivWithinAt f (derivWithin f s (a * x + b)) s (a * x + b)) :
    HasDerivWithinAt (fun t => f (a * t + b)) (a * derivWithin f (Set.preimage (fun t => a * t + b) s) x)
      (Set.preimage (fun t => a * t + b) s) x := by
  sorry

lemma strictMonoOn_of_deriv_ge_pos {f : ℝ → ℝ} {s : Set ℝ} {c : ℝ}
    (hc : 0 < c)
    (hf : ContinuousOn f s)
    (hfd : DifferentiableOn ℝ f s)
    (hderiv : ∀ x ∈ s, c ≤ deriv f x) :
    StrictMonoOn f s := by
  sorry

lemma strictAntiOn_of_deriv_le_neg {f : ℝ → ℝ} {s : Set ℝ} {c : ℝ}
    (hc : c < 0)
    (hf : ContinuousOn f s)
    (hfd : DifferentiableOn ℝ f s)
    (hderiv : ∀ x ∈ s, deriv f x ≤ c) :
    StrictAntiOn f s := by
  sorry

lemma deriv_nonneg_of_convexOn {f : ℝ → ℝ} {a b : ℝ}
    (hf : ConvexOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≥ (f x - f a) / (x - a + 1) := by
  sorry

lemma deriv_nonpos_of_concaveOn {f : ℝ → ℝ} {a b : ℝ}
    (hf : ConcaveOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≤ (f b - f x) / (b - x + 1) := by
  sorry

lemma derivWithin_eq_deriv_of_subset {f : ℝ → ℝ} {s t : Set ℝ} {x : ℝ}
    (hst : s ⊆ t)
    (hx : x ∈ s)
    (ht : t ∈ 𝓝 x)
    (hfd : HasDerivWithinAt f (derivWithin f t x) t x) :
    derivWithin f s x = derivWithin f t x := by
  sorry

lemma derivWithin_eq_deriv_of_isOpen {f : ℝ → ℝ} {s : Set ℝ} {x : ℝ}
    (hs : IsOpen s) (hx : x ∈ s)
    (hfd : HasDerivWithinAt f (deriv f x) s x) :
    derivWithin f s x = deriv f x := by
  sorry

lemma deriv_comp_mul {f : ℝ → ℝ} {g : ℝ → ℝ} {x : ℝ}
    (hf : HasDerivAt f (deriv f (g x)) (g x))
    (hg : HasDerivAt g (deriv g x) x) :
    HasDerivAt (fun t => f (g t)) (deriv f (g x) * deriv g x) x := by
  sorry

lemma deriv_log_abs_of_pos {f : ℝ → ℝ} {x : ℝ}
    (hpos : 0 < f x)
    (hfd : HasDerivAt f (deriv f x) x) :
    HasDerivAt (fun t => Real.log (|f t|)) (deriv f x / f x) x := by
  sorry

lemma meanValueTheorem_segment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {x y : E} {f' : E → ContinuousLinearMap ℝ E ℝ}
    (hfd : ∀ z ∈ Set.segment ℝ x y, HasFDerivAt f (f' z) z)
    (hfcont : ContinuousOn f (Set.segment ℝ x y)) :
    ∃ z ∈ Set.segment ℝ x y, f y - f x = f' z (y - x) := by
  sorry

lemma meanValueInequality_segment {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {x y : E} (L : ℝ)
    (hf : ContinuousOn f (Set.segment ℝ x y))
    (hfd : ∀ z ∈ Set.segment ℝ x y, HasFDerivAt f (ContinuousLinearMap.smulRight (1 : E →L[ℝ] E) (deriv (f ∘ fun t => x + t • (y - x)) 0)) z)
    (hbound : ∀ z ∈ Set.segment ℝ x y, ‖(Classical.choice (Classical.decEq E)) (y - x)‖ ≤ L) :
    ‖f y - f x‖ ≤ L * ‖y - x‖ := by
  sorry

lemma strictConvexOn_of_deriv2_pos {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfd1 : DifferentiableOn ℝ f (Set.Ioo a b))
    (hfd2 : DifferentiableOn ℝ (fun x => deriv f x) (Set.Ioo a b))
    (hpos : ∀ x ∈ Set.Ioo a b, 0 < deriv (fun x => deriv f x) x) :
    StrictConvexOn ℝ (Set.Icc a b) f := by
  sorry

lemma strictConcaveOn_of_deriv2_neg {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfd1 : DifferentiableOn ℝ f (Set.Ioo a b))
    (hfd2 : DifferentiableOn ℝ (fun x => deriv f x) (Set.Ioo a b))
    (hneg : ∀ x ∈ Set.Ioo a b, deriv (fun x => deriv f x) x < 0) :
    StrictConcaveOn ℝ (Set.Icc a b) f := by
  sorry

lemma deriv_integral_eq {f g : ℝ → ℝ} {a : ℝ}
    (hcont : ContinuousOn g (Set.Icc a a))
    (hfd : DifferentiableOn ℝ f (Set.Icc a a))
    (hint : IntervalIntegrable (fun y => g y * deriv f y) Filter.volume a a) :
    deriv (fun x => ∫ y in a..x, g y * deriv f y) a = g a * deriv f a := by
  sorry

lemma derivWithin_eq_zero_of_extreme_on_convex {f : ℝ → ℝ} {D : Set ℝ} {x : ℝ}
    (hD : Convex ℝ D)
    (hx : x ∈ D)
    (hmax : IsLocalMaxOn f D x ∨ IsLocalMinOn f D x)
    (hfd : HasDerivWithinAt f (derivWithin f D x) D x) :
    derivWithin f D x = 0 := by
  sorry

lemma derivWithin_pos_of_strictMonoOn {f : ℝ → ℝ} {D : Set ℝ}
    (hmono : StrictMonoOn f D)
    (hopen : IsOpen D)
    (hfd : DifferentiableOn ℝ f D) :
    ∀ x ∈ D, 0 ≤ deriv f x := by
  sorry

lemma derivWithin_neg_of_strictAntiOn {f : ℝ → ℝ} {D : Set ℝ}
    (hmono : StrictAntiOn f D)
    (hopen : IsOpen D)
    (hfd : DifferentiableOn ℝ f D) :
    ∀ x ∈ D, deriv f x ≤ 0 := by
  sorry

lemma exist_c_between_deriv_bounds {f : ℝ → ℝ} {a b : ℝ} {m M : ℝ}
    (hab : a < b)
    (hfc : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hbound : ∀ x ∈ Set.Ioo a b, m ≤ deriv f x ∧ deriv f x ≤ M) :
    m * (b - a) ≤ f b - f a ∧ f b - f a ≤ M * (b - a) := by
  sorry

lemma meanValueTheorem_vector {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : ℝ → E} {a b : ℝ}
    (hab : a < b)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfD : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b, ‖f b - f a‖ ≤ (b - a) * ‖deriv f c‖ := by
  sorry

lemma meanValueTheorem_vector_strict {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : ℝ → E} {a b : ℝ}
    (hab : a < b)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfD : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b, ‖f b - f a‖ < (b - a) * (‖deriv f c‖ + 1) := by
  sorry

lemma derivWithin_unique_of_convex {f : ℝ → ℝ} {D : Set ℝ} {x : ℝ}
    (hD : Convex ℝ D)
    (hx : x ∈ interior D)
    {d1 d2 : ℝ}
    (h1 : HasDerivWithinAt f d1 D x)
    (h2 : HasDerivWithinAt f d2 D x) :
    d1 = d2 := by
  sorry

lemma domain_mvt_stronger {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : E → ℝ} {s : Set E} {x y : E} {f' : E → ContinuousLinearMap ℝ E ℝ}
    (hf : ∀ z ∈ s, HasFDerivWithinAt f (f' z) s z)
    (hs : Convex ℝ s) (hx : x ∈ s) (hy : y ∈ s) :
    ∃ z ∈ Set.segment ℝ x y, ‖f y - f x‖ ≤ ‖f' z‖ * ‖y - x‖ := by
  sorry

lemma domain_mvt_monovariate {f : ℝ → ℝ} {s : Set ℝ} {a b : ℝ}
    (hf : ∀ x ∈ s, HasDerivWithinAt f (derivWithin f s x) s x)
    (hs : Convex ℝ s) (ha : a ∈ s) (hb : b ∈ s) (hab : a < b) :
    ∃ c ∈ Set.Ioo a b, f b - f a = derivWithin f s c * (b - a) := by
  sorry

lemma differentiableOn_of_deriv_continuous {f : ℝ → ℝ} {s : Set ℝ}
    (hcont : ContinuousOn (fun x => deriv f x) s) :
    DifferentiableOn ℝ f s := by
  sorry

lemma deriv_continuous_of_differentiableOn {f : ℝ → ℝ} {s : Set ℝ}
    (hfd : DifferentiableOn ℝ f s)
    (hsopen : IsOpen s) :
    ContinuousOn (fun x => deriv f x) s := by
  sorry

lemma derivWithin_continuous_of_differentiableOn {f : ℝ → ℝ} {s : Set ℝ}
    (hfd : DifferentiableOn ℝ f s)
    (hsopen : IsOpen s) :
    ContinuousOn (fun x => derivWithin f s x) s := by
  sorry

lemma deriv_strictMono_of_convex {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hconv : StrictConvexOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    StrictMonoOn (fun x => deriv f x) (Set.Ioo a b) := by
  sorry

lemma deriv_strictAnti_of_concave {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hconc : StrictConcaveOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    StrictAntiOn (fun x => deriv f x) (Set.Ioo a b) := by
  sorry

lemma strictMonoOn_of_integral_pos_deriv {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hint : ∀ x y, a ≤ x → x < y → y ≤ b →
      0 < ∫ t in x..y, deriv f t) :
    StrictMonoOn f (Set.Icc a b) := by
  sorry

lemma deriv_le_of_convex_majorant {f g : ℝ → ℝ} {a b : ℝ}
    (hfg : ∀ x ∈ Set.Icc a b, f x ≤ g x)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hgC : ContinuousOn g (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hgd : DifferentiableOn ℝ g (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≤ deriv g x := by
  sorry