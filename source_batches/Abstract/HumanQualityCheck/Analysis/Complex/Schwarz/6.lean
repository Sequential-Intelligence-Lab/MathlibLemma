import Mathlib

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
  have hR : (0 : ℝ) < 1 := by norm_num

  have h_eq : ‖dslope f 0 0‖ = (1 : ℝ) / (1 : ℝ) := by
    simpa [dslope_same, hderiv]

  have h_aff :
      Set.EqOn f (fun z => f 0 + (z - 0) • dslope f 0 0) (Metric.ball (0 : ℂ) 1) :=
    Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div (E := ℂ) (f := f) (c := (0 : ℂ))
      (R₁ := (1 : ℝ)) (R₂ := (1 : ℝ)) (z₀ := (0 : ℂ)) hd (by simpa [h0] using h_maps)
      (by simpa using (Metric.mem_ball_self hR)) h_eq

  have h_eqOn_mul : Set.EqOn f (fun z => z * deriv f 0) (Metric.ball (0 : ℂ) 1) := by
    intro z hz
    have hz' := h_aff hz
    -- simplify the affine formula
    simpa [h0, sub_zero, dslope_same, smul_eq_mul, add_zero] using hz'

  have hnorm : ‖deriv f 0‖ = 1 := hderiv
  rcases (Complex.norm_eq_one_iff').1 hnorm with ⟨θ, -, hθ⟩
  refine ⟨θ, ?_⟩
  intro z hz
  have hz' := h_eqOn_mul hz
  -- rewrite the constant multiplier using Euler's formula
  have : deriv f 0 = Complex.exp (θ * Complex.I) := by
    simpa [hθ] using congrArg id hθ.symm
  -- use commutativity to match the target shape
  -- `exp_mul_I` rewrites `exp (θ * I)` into `cos θ + sin θ * I`.
  -- Then expand and reassociate.
  calc
    f z = z * deriv f 0 := hz'
    _ = z * Complex.exp (θ * Complex.I) := by simpa [this]
    _ = Complex.exp (θ * Complex.I) * z := by simpa [mul_comm]
    _ = (Real.cos θ + Real.sin θ * Complex.I) * z := by
          simpa [Complex.exp_mul_I]
    _ = Real.cos θ * z + Real.sin θ * (Complex.I * z) := by ring
