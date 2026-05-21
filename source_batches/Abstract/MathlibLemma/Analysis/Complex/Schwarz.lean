import Mathlib

/-- If the `dslope` of a function is constant on a nonempty open set, then the function is affine
on that set. -/
lemma eqOn_affine_of_dslope_const {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {f : ℂ → E} {c : ℂ} {U : Set ℂ} (hU : IsOpen U) (hU_nonempty : U.Nonempty)
    (hU' : c ∈ U)
    (hconst : ∃ C : E, Set.EqOn (dslope f c) (fun _ => C) U) :
    ∃ C : E, Set.EqOn f (fun z => f c + (z - c) • C) U := by
  sorry

/-- If a function has zero `dslope` everywhere on a ball, then it is constant on that ball. -/
lemma eqOn_const_of_dslope_eq_zero_on_ball {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {f : ℂ → E} {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hzero : Set.EqOn (dslope f c) (fun _ => 0) (Metric.ball c R)) :
    ∀ z ∈ Metric.ball c R, f z = f c := by
  sorry

/-- If the norm of `dslope` of a function from `ℂ` to a strictly convex space is constant
and equal to the Lipschitz constant on a ball, then the function restricts to a geodesic
segment on that ball. -/
lemma image_ball_subset_segment_of_norm_dslope_const
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R : ℝ} (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hconst : ∀ᵠ z in 𝕜 := by classical exact Filter.principal (Metric.ball c R),
      ‖dslope f c z‖ = ‖dslope f c c‖)
    (hLip : ∀ z ∈ Metric.ball c R, ‖dslope f c z‖ ≤ ‖dslope f c c‖) :
    f '' Metric.ball c R ⊆
      {x | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = f c + t • (dslope f c c)} := by
  classical
  sorry

/-- If `f` is complex differentiable on a ball and has derivative bounded by `L`, then it is
`L`-Lipschitz on any smaller closed ball. -/
lemma lipschitzOnWith_of_deriv_bound_on_ball
    {f : ℂ → ℂ} {c : ℂ} {R r L : ℝ}
    (hrR : 0 < r) (hrR' : r ≤ R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hbound : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ L) :
    LipschitzOnWith L f (Metric.closedBall c r) := by
  sorry

/-- Maximum principle variant: a complex differentiable function with bounded derivative on a ball
attains its Lipschitz bound on the frontier of any smaller ball. -/
lemma norm_sub_le_mul_dist_of_deriv_bound_on_ball
    {f : ℂ → ℂ} {c : ℂ} {R r L : ℝ}
    (hrR : 0 < r) (hrR' : r ≤ R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hbound : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ L) :
    ∀ z w ∈ Metric.closedBall c r,
      ‖f z - f w‖ ≤ L * ‖z - w‖ := by
  sorry

/-- If a complex differentiable map on a ball is distance nonincreasing and has maximal derivative
norm at the center, then the map is affine on that ball. -/
lemma eqOn_affine_of_nonexpanding_and_deriv_max
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hLip : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ ‖deriv f c‖)
    (hNonexp : ∀ z w ∈ Metric.ball c R, dist (f z) (f w) ≤ dist z w) :
    ∃ C : ℂ, Set.EqOn f (fun z => f c + (z - c) * C) (Metric.ball c R) := by
  sorry

/-- In the setting of the Schwarz lemma, if the norm of the derivative at the center equals `1`
and the map is self-map of the unit disk centered at `0`, then `f` is a rotation. -/
lemma complex_eqOn_rotation_of_norm_deriv_eq_one_on_unitDisk
    {f : ℂ → ℂ}
    (hd : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (h0 : f 0 = 0)
    (hderiv : ‖deriv f 0‖ = 1) :
    ∃ θ : ℝ, Set.EqOn f (fun z => Real.cos θ * z + Real.sin θ * (Complex.I * z))
      (Metric.ball 0 1) := by
  sorry

/-- A variant of the Schwarz lemma on an annulus for maps fixing the inner boundary. -/
lemma norm_deriv_le_on_annulus
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (h_maps : Set.MapsTo f (Metric.annulus c r R) (Metric.annulus c r R))
    (hfix : ∀ z ∈ Metric.sphere c r, f z = z) :
    ∀ z ∈ Metric.annulus c r R, ‖deriv f z‖ ≤ 1 := by
  sorry

/-- A version of Schwarz lemma for maps from a disk into a convex subset of a complex normed space. -/
lemma norm_deriv_le_div_of_mapsTo_convex
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    {f : ℂ → E} {c : ℂ} {R₁ : ℝ} {K : Set E}
    (hR : 0 < R₁)
    (hK : Convex ℝ K)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R₁))
    (h_maps : Set.MapsTo f (Metric.ball c R₁) K)
    (hCenter : f c ∈ K)
    (hBound : ∀ z ∈ K, ‖z - f c‖ ≤ 1) :
    ‖deriv f c‖ ≤ 1 / R₁ := by
  sorry

/-- If a complex differentiable map sends a ball into a strictly smaller ball with the same center,
then its derivative at the center has strictly smaller norm than the ratio of radii. -/
lemma norm_deriv_lt_div_of_mapsTo_strictSubball
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R₁ R₂ : ℝ}
    (hR₁ : 0 < R₁) (hR₂ : 0 < R₂) (hsub : R₂ < R₁)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R₁))
    (h_maps : Set.MapsTo f (Metric.ball c R₁) (Metric.ball (f c) R₂)) :
    ‖deriv f c‖ < R₂ / R₁ := by
  sorry

/-- If a map from `ℂ` to a strictly convex normed space maps a ball into a smaller concentric ball
and has derivative norm equal to the radius ratio at the center, then the image of any radius is a
straight segment. -/
lemma image_segment_eq_segment_of_norm_deriv_eq_div
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R₁ R₂ : ℝ}
    (hR₁ : 0 < R₁) (hR₂ : 0 < R₂)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R₁))
    (h_maps : Set.MapsTo f (Metric.ball c R₁) (Metric.ball (f c) R₂))
    (hderiv : ‖deriv f c‖ = R₂ / R₁) :
    ∀ θ : ℝ, f '' {z | ∃ t ∈ (Icc (0 : ℝ) R₁), z = c + t * Complex.exp (θ * Complex.I)} ⊆
      {x | ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ x = f c + t • (deriv f c)} := by
  sorry

/-- If the derivative of a complex differentiable function is bounded below in norm on a ball,
and the function is injective on the ball, then it is biLipschitz on any smaller closed ball. -/
lemma biLipschitzOn_closedBall_of_deriv_bound_below
    {f : ℂ → ℂ} {c : ℂ} {R r m M : ℝ}
    (hr : 0 < r) (hrR : r ≤ R) (hm : 0 < m)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hboundAbove : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ M)
    (hboundBelow : ∀ z ∈ Metric.ball c R, m ≤ ‖deriv f z‖)
    (hinj : Set.InjOn f (Metric.ball c R)) :
    ∃ K > 0, ∀ z w ∈ Metric.closedBall c r,
      K⁻¹ * dist z w ≤ dist (f z) (f w) ∧ dist (f z) (f w) ≤ K * dist z w := by
  sorry

/-- If a map from `ℂ` to `ℂ` is differentiable on a ball and isometry on that ball, then its
derivative has constant norm `1` on the ball. -/
lemma norm_deriv_eq_one_of_isometryOn_ball
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hisom : IsometryOn f (Metric.ball c R)) :
    ∀ z ∈ Metric.ball c R, ‖deriv f z‖ = 1 := by
  sorry

/-- If a complex differentiable map on an open set preserves all distances, then it is a Euclidean
isometry. -/
lemma isometry_of_isometryOn_univ_complex
    {f : ℂ → ℂ}
    (hDiff : Differentiable ℂ f)
    (hisom : ∀ z w : ℂ, dist (f z) (f w) = dist z w) :
    Isometry f := by
  sorry

/-- A complex differentiable map with strictly bounded derivative norm on a connected open set is
strictly contracting in the large, i.e., powers of the map converge uniformly on compacts to a
constant. -/
lemma tendsto_iterate_to_constant_of_deriv_norm_lt_one
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (h_maps : Set.MapsTo f U U)
    (hbound : ∀ z ∈ U, ‖deriv f z‖ < 1) :
    ∀ K ⊆ U, IsCompact K →
      ∃ c : ℂ, Tendsto (fun n : ℕ => fun z : K => (fun^[n] f) z) atTop
        (𝓝 fun _ => c) := by
  sorry

/-- If a function from `ℂ` to a strictly convex normed space is differentiable on a ball and its
image lies on a line, then the function is affine on that ball. -/
lemma eqOn_affine_of_image_subset_line
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {R : ℝ} {x₀ v : E}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hImage : f '' (Metric.ball c R) ⊆ {x | ∃ t : ℝ, x = x₀ + t • v}) :
    ∃ C : E, Set.EqOn f (fun z => f c + (z - c) • C) (Metric.ball c R) := by
  sorry

/-- A version of Cauchy integral estimate specialized to norms on circles in `ℂ`. -/
lemma norm_deriv_le_cauchy_integral_bound
    {f : ℂ → ℂ} {c : ℂ} {R M : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.closedBall c R))
    (hBound : ∀ z ∈ Metric.sphere c R, ‖f z‖ ≤ M) :
    ‖deriv f c‖ ≤ M / R := by
  sorry

/-- If a complex differentiable function on a convex open set has derivative bounded by `L`, then
it is `L`-Lipschitz on that set. -/
lemma lipschitzOnWith_of_deriv_bound_on_convex
    {f : ℂ → ℂ} {U : Set ℂ} (hUopen : IsOpen U) (hUconv : Convex ℝ U)
    (hDiff : DifferentiableOn ℂ f U) {L : ℝ}
    (hbound : ∀ z ∈ U, ‖deriv f z‖ ≤ L) :
    LipschitzOnWith L f U := by
  sorry

/-- If a holomorphic self-map of the unit disk has two distinct fixed points in the disk, then it
is the identity. -/
lemma eqOn_id_of_two_fixed_points_in_unitDisk
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    {z₁ z₂ : ℂ} (hz₁ : z₁ ∈ Metric.ball 0 1) (hz₂ : z₂ ∈ Metric.ball 0 1) (hne : z₁ ≠ z₂)
    (hfix₁ : f z₁ = z₁) (hfix₂ : f z₂ = z₂) :
    Set.EqOn f id (Metric.ball 0 1) := by
  sorry

/-- If a holomorphic self-map of the unit disk fixes three boundary points, then it is the identity. -/
lemma eqOn_id_of_three_boundary_fixed_points
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.closedBall 0 1))
    (h_maps : Set.MapsTo f (Metric.closedBall 0 1) (Metric.closedBall 0 1))
    {z₁ z₂ z₃ : ℂ}
    (hz₁ : z₁ ∈ Metric.sphere 0 1)
    (hz₂ : z₂ ∈ Metric.sphere 0 1)
    (hz₃ : z₃ ∈ Metric.sphere 0 1)
    (hdistinct : z₁ ≠ z₂ ∧ z₂ ≠ z₃ ∧ z₁ ≠ z₃)
    (hfix₁ : f z₁ = z₁) (hfix₂ : f z₂ = z₂) (hfix₃ : f z₃ = z₃) :
    Set.EqOn f id (Metric.closedBall 0 1) := by
  sorry

/-- A map from `ℂ` to `ℂ` that is holomorphic and has constant derivative `1` on a connected
open set is of the form `z ↦ z + c`. -/
lemma eqOn_add_const_of_deriv_one
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv : ∀ z ∈ U, deriv f z = 1) :
    ∃ c : ℂ, Set.EqOn f (fun z => z + c) U := by
  sorry

/-- A map from `ℂ` to `ℂ` that is holomorphic and has constant derivative `a ≠ 0` on a connected
open set is of the form `z ↦ a * z + b`. -/
lemma eqOn_affine_of_deriv_const_ne_zero
    {f : ℂ → ℂ} {U : Set ℂ} {a : ℂ}
    (ha : a ≠ 0)
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv : ∀ z ∈ U, deriv f z = a) :
    ∃ b : ℂ, Set.EqOn f (fun z => a * z + b) U := by
  sorry

/-- If a holomorphic map on a convex open set has zero derivative everywhere, then it is constant. -/
lemma eqOn_const_of_deriv_eq_zero
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv : ∀ z ∈ U, deriv f z = 0) :
    ∃ c : ℂ, Set.EqOn f (fun _ => c) U := by
  sorry

/-- A self-map of the unit disk that is conformal at a point and has derivative of modulus one
extends to a Möbius automorphism of the unit disk. -/
lemma exists_moebius_of_conformal_at_unitDisk
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableAt ℂ f z₀)
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hderiv : ‖deriv f z₀‖ = 1) :
    ∃ φ : ℂ ≃ᵐ MobiusTransform, True := by
  -- NOTE: placeholder type; in mathlib the precise type for Möbius maps is different.
  sorry

/-- If a holomorphic self-map of the unit disk has a boundary fixed point with nonzero angular
derivative greater than one, then the map is not distance nonincreasing near that point. -/
lemma not_nonexpanding_near_boundary_fixed_point
    {f : ℂ → ℂ} {ζ : ℂ}
    (hζ : ζ ∈ Metric.sphere 0 1)
    (hDiff : DifferentiableAt ℂ f ζ)
    (h_maps : Set.MapsTo f (Metric.closedBall 0 1) (Metric.closedBall 0 1))
    (hfix : f ζ = ζ)
    (hanger : 1 < ‖deriv f ζ‖) :
    ∀ᶠ z in 𝓝 ζ, dist (f z) ζ > dist z ζ := by
  sorry

/-- If a complex differentiable map has bounded imaginary part on an unbounded region of `ℂ`,
then either the derivative tends to zero at infinity or the map is affine with pure imaginary
slope. -/
lemma derivative_atInfinity_or_affine_of_bounded_im
    {f : ℂ → ℂ}
    (hDiff : Differentiable ℂ f)
    (hBound : ∃ M : ℝ, ∀ z : ℂ, |(f z).im| ≤ M) :
    (Tendsto (fun z : ℂ => deriv f z) Filter.atTop (𝓝 0)) ∨
      ∃ b : ℂ, ∃ α : ℝ, (∀ z : ℂ, f z = α * Complex.I * z + b) := by
  sorry

/-- If a holomorphic map from `ℂ` to `ℂ` has derivative of constant modulus and is not constant,
then it is an affine map with derivative of that modulus times a unit complex number. -/
lemma eqOn_affine_of_deriv_constant_norm
    {f : ℂ → ℂ} {U : Set ℂ} {L : ℝ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv_nonconst : ∃ z₁ z₂ ∈ U, deriv f z₁ ≠ deriv f z₂)
    (hderiv_norm : ∀ z ∈ U, ‖deriv f z‖ = L) :
    ∃ a b : ℂ, ‖a‖ = L ∧ Set.EqOn f (fun z => a * z + b) U := by
  sorry

/-- A complex differentiable map defined on a punctured disk with bounded derivative extends
holomorphically to the center. -/
lemma differentiableAt_of_deriv_bounded_on_puncturedDisk
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R \ {c}))
    (hBound : ∃ M : ℝ, ∀ z ∈ Metric.ball c R \ {c}, ‖deriv f z‖ ≤ M) :
    DifferentiableAt ℂ f c := by
  sorry

/-- If the derivative of a holomorphic function vanishes at all but countably many points of an open
set, then the function is constant on each connected component. -/
lemma eqOn_const_of_deriv_zero_aesle
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U)
    (hDiff : DifferentiableOn ℂ f U)
    (hderiv_zero_ae :
      (∂z in U, deriv f z = 0).CountableComplement) :
    ∀ C : Set ℂ, IsPreconnected C → C ⊆ U →
      ∃ c : ℂ, Set.EqOn f (fun _ => c) C := by
  sorry

/-- If a complex differentiable map on a ball is injective and has nonvanishing derivative, then
it is a conformal equivalence onto its image. -/
lemma conformalEquiv_of_injective_and_deriv_ne_zero_on_ball
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hderiv_ne : ∀ z ∈ Metric.ball c R, deriv f z ≠ 0)
    (hinj : Set.InjOn f (Metric.ball c R)) :
    ∃ φ : ConformalEquiv ℂ ℂ, Set.EqOn f φ (Metric.ball c R) := by
  sorry

/-- If a holomorphic map on the unit disk has derivative of modulus at most `k < 1` everywhere,
then its iterates converge uniformly on compact subsets to a constant. -/
lemma tendsto_iterate_const_of_deriv_norm_le_k_lt_one
    {f : ℂ → ℂ} (k : ℝ)
    (hk0 : 0 ≤ k) (hk1 : k < 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hbound : ∀ z ∈ Metric.ball 0 1, ‖deriv f z‖ ≤ k) :
    ∀ K ⊆ Metric.ball 0 1, IsCompact K →
      ∃ c : ℂ, Tendsto (fun n : ℕ => fun z : K => (fun^[n] f) z) atTop
        (𝓝 fun _ => c) := by
  sorry

/-- If a holomorphic function on the unit disk has nonnegative real part, then it satisfies a
growth bound proportional to `(1 + |z|)/(1 - |z|)`. -/
lemma norm_le_poisson_bound_of_nonneg_re_on_unitDisk
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hRe : ∀ z ∈ Metric.ball 0 1, 0 ≤ (f z).re) :
    ∃ C : ℝ, ∀ z ∈ Metric.ball 0 1,
      ‖f z‖ ≤ C * (1 + ‖z‖) / (1 - ‖z‖) := by
  sorry

/-- If a holomorphic map on the unit disk is bounded and vanishes at an accumulation point, then
it is identically zero. -/
lemma eqOn_zero_of_vanishes_at_accumulation
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hBound : ∃ M : ℝ, ∀ z ∈ Metric.ball 0 1, ‖f z‖ ≤ M)
    {z₀ : ℂ} (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hacc : IsClosed {z | f z = 0})
    (hinf : {z | f z = 0}.Infinite) :
    Set.EqOn f (fun _ => 0) (Metric.ball 0 1) := by
  sorry

/-- If a holomorphic function on a disk has a removable singularity at the center and maps the
punctured disk into a bounded set, then its derivative at the center is bounded by the same bound
divided by the radius. -/
lemma norm_deriv_le_div_of_puncturedDisk_bound
    {f : ℂ → ℂ} {c : ℂ} {R M : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R \ {c}))
    (hBound : ∀ z ∈ Metric.ball c R \ {c}, ‖f z‖ ≤ M)
    (hext : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g (Metric.ball c R) ∧
      (∀ z ∈ Metric.ball c R \ {c}, g z = f z)) :
    ‖deriv f c‖ ≤ M / R := by
  sorry

/-- If a holomorphic map on the unit disk is inner (i.e., has unimodular radial limits a.e. on the
boundary), then its derivative at the origin is bounded by `1` in norm. -/
lemma norm_deriv_le_one_of_inner_function
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hInner : False := by trivial) :
    ‖deriv f 0‖ ≤ 1 := by
  -- placeholder `hInner` as the theory of inner functions is not fully in mathlib.
  sorry

/-- If a holomorphic function on the unit disk satisfies a Schwarz-Pick inequality with equality
at two distinct points, then it is a Möbius automorphism of the disk. -/
lemma moebius_of_schwarzPick_eq_two_points
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    {z₁ z₂ : ℂ} (hz₁ : z₁ ∈ Metric.ball 0 1) (hz₂ : z₂ ∈ Metric.ball 0 1) (hne : z₁ ≠ z₂)
    (h_eq₁ : dist (f z₁) (f z₂) = dist z₁ z₂)
    (h_eq₂ : dist (f (-z₁)) (f (-z₂)) = dist (-z₁) (-z₂)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  -- placeholder type; actual Möbius map type is different.
  sorry

/-- A Lipschitz map from `ℂ` to a strictly convex normed space that preserves the lengths of all
segments through a point is affine. -/
lemma eqOn_affine_of_preserves_lengths
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {c : ℂ} {L : ℝ}
    (hLip : LipschitzWith L f)
    (hLen : ∀ θ : ℝ, ∀ r > 0,
      dist (f (c + r * Complex.exp (θ * Complex.I))) (f c) =
        r * dist (f (c + Complex.exp (θ * Complex.I))) (f c)) :
    ∃ C : E, ∀ z : ℂ, f z = f c + (z - c) • C := by
  sorry

/-- If a function is complex differentiable on a ball and its derivative is Hölder continuous of
exponent `α ∈ (0,1]`, then the function is `C^{1,α}` on any smaller ball. -/
lemma holderOnWith_deriv_to_holderOnWith_function
    {f : ℂ → ℂ} {c : ℂ} {R r α C : ℝ}
    (hr : 0 < r) (hrR : r ≤ R)
    (hα : 0 < α ∧ α ≤ 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hHolder : ∀ z w ∈ Metric.ball c R,
      ‖deriv f z - deriv f w‖ ≤ C * ‖z - w‖ ^ (α : ℝ)) :
    ∀ z w ∈ Metric.closedBall c r,
      ‖f z - f w - deriv f c * (z - w)‖ ≤
        (C * r ^ (α + 1)) * ‖z - w‖ := by
  sorry

/-- If a complex differentiable function has derivative with strictly positive real part on a
simply connected region, then it is injective there. -/
lemma injOn_of_deriv_re_pos
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsSimplyConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hRePos : ∀ z ∈ U, 0 < (deriv f z).re) :
    Set.InjOn f U := by
  sorry

/-- If a complex differentiable map on a ball sends radial segments to radial segments and preserves
the center, then it is radial, i.e., `f z = g (‖z‖) * z` for some scalar-valued function `g`. -/
lemma eqOn_radial_of_maps_radial_segments
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hfix : f c = c)
    (hRadial : ∀ θ : ℝ, ∀ r ∈ Icc (0 : ℝ) R,
      ∃ s : ℝ, f (c + r * Complex.exp (θ * Complex.I)) =
        c + s * Complex.exp (θ * Complex.I)) :
    ∃ g : ℝ → ℝ, ∀ z ∈ Metric.ball c R,
      f z = c + g (‖z - c‖) * (z - c) := by
  sorry

/-- A version of the maximum modulus principle for functions valued in a strictly convex normed
space: if the norm of a holomorphic function attains a local maximum in the interior of a domain,
then the function is constant on the connected component. -/
lemma eqOn_const_of_local_max_norm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E} {U : Set ℂ} {z₀ : ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hz₀ : z₀ ∈ U)
    (hDiff : DifferentiableOn ℂ f U)
    (hmax : ∀ᵠ z in 𝓝[<] z₀, ‖f z‖ ≤ ‖f z₀‖) :
    ∃ c : E, Set.EqOn f (fun _ => c) U := by
  sorry

/-- A version of Schwarz lemma in several complex variables for a map from `ℂ` to a complex Banach
space with an equivalent norm making the unit ball strictly convex. -/
lemma norm_deriv_le_of_mapsTo_strictConvexUnitBall
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
    [StrictConvexSpace ℝ E]
    {f : ℂ → E}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (h0 : f 0 = 0) :
    ‖deriv f 0‖ ≤ 1 := by
  sorry

/-- A complex differentiable function on a star-shaped open set with center `c` can be reconstructed
from its derivative via a path integral. -/
lemma eqOn_of_integral_deriv
    {f : ℂ → ℂ} {U : Set ℂ} {c : ℂ}
    (hUopen : IsOpen U) (hStar : StarConvex ℝ c U)
    (hDiff : DifferentiableOn ℂ f U)
    (hDerivInt :
      ∀ z ∈ U, f z = f c + ∫ t in (0 : ℝ)..1, deriv f (c + t • (z - c)) * (z - c)) :
    True := by
  -- placeholder lemma schema about reconstruction from integral of derivative
  trivial

/-- If a holomorphic function on the unit disk vanishes to order `n` at the origin, then its norm
on any smaller disk of radius `r` is bounded by `C r^n` for some constant `C`. -/
lemma norm_le_C_mul_rpow_order_of_vanishing
    {f : ℂ → ℂ} {n : ℕ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hvanish : ∀ k ≤ n, deriv^[k] f 0 = 0)
    (hBound : ∃ M : ℝ, ∀ z ∈ Metric.ball 0 1, ‖f z‖ ≤ M) :
    ∃ C : ℝ, ∀ r ∈ Icc (0 : ℝ) 1,
      ∀ z ∈ Metric.ball 0 r, ‖f z‖ ≤ C * r ^ n := by
  sorry

/-- If a holomorphic function on a disk has constant argument on a radius, then it is either
constant or its image lies on a line. -/
lemma image_radius_subset_line_of_arg_const
    {f : ℂ → ℂ} {c : ℂ} {R : ℝ} {θ : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hArg : ∀ r ∈ Icc (0 : ℝ) R, Arg (f (c + r * Complex.exp (θ * Complex.I))) =
      Arg (f c)) :
    (∃ z w ∈ Metric.ball c R, f z ≠ f w) →
    ∃ a b : ℂ, ∀ z ∈ Metric.ball c R, f z = a * z + b := by
  sorry

/-- A complex differentiable function on a bounded domain that is Lipschitz and has zero derivative
on a set with an accumulation point is constant. -/
lemma eqOn_const_of_deriv_zero_on_accumulation
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hBound : Bounded U)
    (hDiff : DifferentiableOn ℂ f U)
    (hLip : ∃ L : ℝ, LipschitzOnWith L f U)
    {A : Set ℂ} (hA : A ⊆ U) (hAcc : ∃ z₀ ∈ A, z₀ ∈ closure (A \ {z₀}))
    (hDerivZero : ∀ z ∈ A, deriv f z = 0) :
    ∃ c : ℂ, Set.EqOn f (fun _ => c) U := by
  sorry

/-- A complex differentiable bijection between bounded convex open subsets of `ℂ` with bounded
inverse derivative is biLipschitz. -/
lemma biLipschitz_of_biholomorph_between_bounded_convex
    {f : ℂ → ℂ} {U V : Set ℂ}
    (hUopen : IsOpen U) (hVopen : IsOpen V)
    (hUconv : Convex ℝ U) (hVconv : Convex ℝ V)
    (hUbound : Bounded U) (hVbound : Bounded V)
    (hDiff : DifferentiableOn ℂ f U)
    (hMaps : Set.MapsTo f U V)
    (hBij : Set.BijOn f U V)
    (hInvDiff : ∃ g : ℂ → ℂ, DifferentiableOn ℂ g V ∧
      (∀ y ∈ V, g (f y) = y) ∧ (∀ x ∈ U, f (g x) = x)) :
    ∃ K > 0, ∀ z w ∈ U,
      K⁻¹ * dist z w ≤ dist (f z) (f w) ∧ dist (f z) (f w) ≤ K * dist z w := by
  sorry

/-- If a complex differentiable function is harmonic (real and imaginary parts harmonic) and its
gradient vanishes on a set with an accumulation point, then the function is constant. -/
lemma eqOn_const_of_harmonic_grad_zero
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconn : IsConnected U)
    (hDiff : DifferentiableOn ℂ f U)
    (hHarmRe : True) (hHarmIm : True)
    {A : Set ℂ} (hA : A ⊆ U) (hAcc : ∃ z₀ ∈ A, z₀ ∈ closure (A \ {z₀}))
    (hGradZero : ∀ z ∈ A, deriv f z = 0) :
    ∃ c : ℂ, Set.EqOn f (fun _ => c) U := by
  -- `hHarmRe`, `hHarmIm` placeholders about harmonicity of real and imaginary parts
  sorry

/-- If a complex differentiable map on an annulus preserves distances along each circle centered
at `c`, then it is a rotation around `c`. -/
lemma eqOn_rotation_of_isometry_on_circles
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (hIsoCircle :
      ∀ ρ ∈ Set.Icc r R,
        IsometryOn f (Metric.sphere c ρ)) :
    ∃ θ : ℝ, ∀ z ∈ Metric.annulus c r R,
      f z = c + Complex.exp (θ * Complex.I) * (z - c) := by
  sorry

/-- If a holomorphic map from the unit disk to itself has a sequence of distinct fixed points
converging inside the disk, then it is the identity. -/
lemma eqOn_id_of_fixed_points_converge_inside
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (z : ℕ → ℂ)
    (hz_in : ∀ n, z n ∈ Metric.ball 0 1)
    (hz_fix : ∀ n, f (z n) = z n)
    (hz_distinct : ∀ m n, m ≠ n → z m ≠ z n)
    (hz_tendsto : Tendsto z atTop (𝓝 (0 : ℂ))) :
    Set.EqOn f id (Metric.ball 0 1) := by
  sorry

/-- If a holomorphic function on an unbounded strip has bounded real part, then its derivative
tends to zero along vertical lines. -/
lemma tendsto_deriv_vertical_strip_of_bounded_re
    {f : ℂ → ℂ} {a b : ℝ}
    (hDiff : Differentiable ℂ f)
    (hStrip : ∀ z : ℂ, a < z.re ∧ z.re < b → True)
    (hBoundRe : ∃ M : ℝ, ∀ z : ℂ, a < z.re → z.re < b → |(f z).re| ≤ M) :
    ∀ x ∈ Ioo a b, Tendsto (fun t : ℝ => deriv f (x + t * Complex.I)) atTop (𝓝 0) := by
  sorry

/-- A holomorphic function on the unit disk with real-valued image is constant. -/
lemma eqOn_const_of_real_valued_on_unitDisk
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hReal : ∀ z ∈ Metric.ball 0 1, (f z).im = 0) :
    ∃ c : ℝ, Set.EqOn f (fun _ => (c : ℝ)) (Metric.ball 0 1) := by
  sorry

/-- A holomorphic function on the unit disk with image contained in a line `ℝ`-affine subspace
of `ℂ` is either constant or maps the disk into that line as a complex affine map. -/
lemma eqOn_affine_or_const_of_image_in_real_line
    {f : ℂ → ℂ} {a b : ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hImage : f '' (Metric.ball 0 1) ⊆ {z : ℂ | ∃ t : ℝ, z = a + t • b}) :
    (∃ c : ℂ, Set.EqOn f (fun _ => c) (Metric.ball 0 1)) ∨
      ∃ α β : ℂ, Set.EqOn f (fun z => α * z + β) (Metric.ball 0 1) := by
  sorry

/-- A holomorphic function on an annulus with constant modulus on each boundary component is of
the form `c z^n` for some integer `n` and complex `c`. -/
lemma eqOn_monomial_of_modulus_constant_on_boundaries
    {f : ℂ → ℂ} {c : ℂ} {r R : ℝ}
    (hr : 0 < r) (hR : r < R)
    (hDiff : DifferentiableOn ℂ f (Metric.annulus c r R))
    (hBoundInner : ∃ M₁ : ℝ, ∀ z ∈ Metric.sphere c r, ‖f z‖ = M₁)
    (hBoundOuter : ∃ M₂ : ℝ, ∀ z ∈ Metric.sphere c R, ‖f z‖ = M₂) :
    ∃ (n : ℤ) (a : ℂ), Set.EqOn f (fun z => a * (z - c) ^ n) (Metric.annulus c r R) := by
  sorry

/-- A holomorphic function on a disk with bounded derivative in norm and vanishing derivative at
the center is of quadratic order at the center. -/
lemma norm_le_C_mul_dist_sq_of_deriv_zero
    {f : ℂ → ℂ} {c : ℂ} {R M : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball c R))
    (hDerivZero : deriv f c = 0)
    (hDerivBound : ∀ z ∈ Metric.ball c R, ‖deriv f z‖ ≤ M) :
    ∃ C : ℝ, ∀ z ∈ Metric.ball c R,
      ‖f z - f c‖ ≤ C * dist z c ^ 2 := by
  sorry

/-- A holomorphic self-map of the unit disk with derivative of modulus exactly one at the origin
and fixing the origin is a disk automorphism preserving the origin. -/
lemma exists_disk_automorphism_of_norm_deriv_eq_one
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hfix : f 0 = 0)
    (hderiv : ‖deriv f 0‖ = 1) :
    ∃ a : ℂ, ‖a‖ < 1 ∧
      Set.EqOn f (fun z => (z + a) / (1 + Complex.conj a * z)) (Metric.ball 0 1) := by
  sorry

/-- A holomorphic map from the unit disk to itself that preserves the hyperbolic distance between
two distinct points is a Möbius automorphism. -/
lemma moebius_of_preserves_hyperbolic_dist_two_points
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    {z₁ z₂ : ℂ} (hz₁ : z₁ ∈ Metric.ball 0 1) (hz₂ : z₂ ∈ Metric.ball 0 1) (hne : z₁ ≠ z₂)
    (hHyp : dist z₁ z₂ = dist (f z₁) (f z₂)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  -- placeholder again for actual Möbius automorphism structure
  sorry

/-- A holomorphic map from a disk that is distance nonincreasing in the Poincaré metric is either
constant or a disk automorphism. -/
lemma constant_or_automorphism_of_nonexpanding_hyperbolic
    {f : ℂ → ℂ} {R : ℝ}
    (hR : 0 < R)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 R))
    (h_maps : Set.MapsTo f (Metric.ball 0 R) (Metric.ball 0 R))
    (hHypNonexp : ∀ z w ∈ Metric.ball 0 R,
      dist z w ≥ dist (f z) (f w)) :
    (∃ c : ℂ, Set.EqOn f (fun _ => c) (Metric.ball 0 R)) ∨
      ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry

/-- A holomorphic map on the unit disk that sends radial lines to geodesics in the hyperbolic
metric is a Möbius transformation. -/
lemma moebius_of_maps_radial_to_hyperbolic_geodesics
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hGeo : ∀ θ : ℝ, ∀ r ∈ Icc (0 : ℝ) 1,
      True) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry

/-- A complex differentiable map on a convex domain which maps straight segments to straight
segments and is not constant must be affine. -/
lemma eqOn_affine_of_maps_segments
    {f : ℂ → ℂ} {U : Set ℂ}
    (hUopen : IsOpen U) (hUconv : Convex ℝ U)
    (hDiff : DifferentiableOn ℂ f U)
    (hSeg : ∀ x y ∈ U, ∀ t ∈ Icc (0 : ℝ) 1,
      f (t • x + (1 - t) • y) =
        t • f x + (1 - t) • f y) :
    ∃ a b : ℂ, Set.EqOn f (fun z => a * z + b) U := by
  sorry

/-- If a holomorphic function on the unit disk has radial limits equal to `0` a.e. on the boundary,
then it is identically zero. -/
lemma eqOn_zero_of_radial_limits_zero_ae_boundary
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hRadialZero : False := by trivial) :
    Set.EqOn f (fun _ => 0) (Metric.ball 0 1) := by
  -- placeholder; full theory of radial limits not yet in mathlib
  sorry

/-- A bounded holomorphic function on a strip that tends to zero along one boundary component
is uniquely determined and satisfies an exponential decay estimate. -/
lemma norm_le_C_mul_exp_decay_on_strip
    {f : ℂ → ℂ} {a b : ℝ}
    (hDiff : Differentiable ℂ f)
    (hBound : ∃ M : ℝ, ∀ z : ℂ, a < z.re → z.re < b → ‖f z‖ ≤ M)
    (hZeroBoundary : ∀ t : ℝ, Tendsto (fun x : ℝ => f (a + x * Complex.I)) atTop (𝓝 0)) :
    ∃ C λ : ℝ, 0 < λ ∧
      ∀ z : ℂ, a < z.re → z.re < b → ‖f z‖ ≤ C * Real.exp (-λ * (z.re - a)) := by
  sorry

/-- A holomorphic function with derivative having nonnegative real part on the unit disk is
univalent (injective) if and only if the real part is strictly positive. -/
lemma injOn_iff_deriv_re_pos_or_zero
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hReNonneg : ∀ z ∈ Metric.ball 0 1, 0 ≤ (deriv f z).re) :
    (Set.InjOn f (Metric.ball 0 1) ↔ ∀ z ∈ Metric.ball 0 1, 0 < (deriv f z).re) := by
  sorry

/-- If a holomorphic map on the unit disk satisfies the Schwarz-Pick inequality with equality at
one interior point, then it is a disk automorphism. -/
lemma moebius_of_schwarzPick_eq_at_point
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hEq : ‖deriv f z₀‖ = (1 - ‖f z₀‖^2) / (1 - ‖z₀‖^2)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry

/-- A holomorphic map on the unit disk that preserves the pseudohyperbolic distance is a Möbius
automorphism. -/
lemma moebius_of_preserves_pseudohyperbolic
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hps : ∀ z w ∈ Metric.ball 0 1,
      ‖(f z - f w) / (1 - Complex.conj (f w) * f z)‖ =
        ‖(z - w) / (1 - Complex.conj w * z)‖) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry

/-- A Schwarz lemma for maps between balls in higher dimensional complex spaces: a holomorphic map
from the unit ball in `ℂ` to a strictly convex Banach space mapping `0` to `0` is norm-contractive. -/
lemma norm_le_norm_of_mapsTo_ball_self_higher
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [StrictConvexSpace ℝ E]
    {f : ℂ → E}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (h0 : f 0 = 0) :
    ∀ z ∈ Metric.ball 0 1, ‖f z‖ ≤ ‖z‖ := by
  sorry

/-- A rigidity lemma: if a holomorphic self-map of the unit disk has derivative of modulus `1` at
a point and realizes equality in the hyperbolic contraction inequality at that point, then it is
an automorphism. -/
lemma moebius_of_hyperbolic_equality_at_point
    {f : ℂ → ℂ} {z₀ : ℂ}
    (hz₀ : z₀ ∈ Metric.ball 0 1)
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (h_maps : Set.MapsTo f (Metric.ball 0 1) (Metric.ball 0 1))
    (hEq : ‖deriv f z₀‖ = (1 - ‖f z₀‖^2) / (1 - ‖z₀‖^2)) :
    ∃ φ : ℂ →₁₀ ℂ, True := by
  sorry