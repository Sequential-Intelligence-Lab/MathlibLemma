import Mathlib
lemma meanValueTheorem_vector {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : ℝ → E} {a b : ℝ}
    (hab : a < b)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hfD : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Ioo a b, ‖f b - f a‖ ≤ (b - a) * ‖deriv f c‖ := by
  classical
  by_cases hzero : f b - f a = 0
  · refine ⟨(a + b) / 2, ?_, ?_⟩
    · constructor <;> linarith
    · simp [hzero, sub_nonneg.mpr hab.le, mul_nonneg]
  · have hx : f b - f a ≠ 0 := hzero
    obtain ⟨g, hg_norm, hg_apply⟩ := exists_dual_vector ℝ (f b - f a) hx
    let φ : ℝ → ℝ := fun t => g (f t)
    have hφC : ContinuousOn φ (Set.Icc a b) := g.continuous.comp_continuousOn hfC
    have hφD : DifferentiableOn ℝ φ (Set.Ioo a b) := g.differentiable.comp_differentiableOn hfD
    rcases exists_deriv_eq_slope φ hab hφC hφD with ⟨c, hc, hderiv⟩
    refine ⟨c, hc, ?_⟩
    have hba_ne : b - a ≠ 0 := sub_ne_zero.mpr hab.ne'
    have hmul' : deriv φ c * (b - a) = φ b - φ a := (eq_div_iff hba_ne).1 hderiv
    have hmul : (b - a) * deriv φ c = φ b - φ a := by
      simpa [mul_comm, mul_left_comm, mul_assoc] using hmul'

    have hf_at : DifferentiableAt ℝ f c :=
      (hfD c hc).differentiableAt <| IsOpen.mem_nhds isOpen_Ioo hc
    have hderivφ : deriv φ c = g (deriv f c) := by
      simpa [φ, deriv_const] using
        (deriv_clm_apply (c := fun _ : ℝ => (g : E →L[ℝ] ℝ)) (u := f)
          (x := c)
          (by simpa using
            (differentiableAt_const :
              DifferentiableAt ℝ (fun _ : ℝ => (g : E →L[ℝ] ℝ)) c))
          hf_at)

    have hbapos : 0 ≤ b - a := sub_nonneg.mpr hab.le
    have hnorm_eq : ‖f b - f a‖ = (b - a) * deriv φ c := by
      calc
        ‖f b - f a‖ = g (f b - f a) := by simpa [hg_apply]
        _ = φ b - φ a := by
          simpa [φ] using (g.map_sub (f b) (f a))
        _ = (b - a) * deriv φ c := by
          simpa using hmul.symm

    calc
      ‖f b - f a‖ = (b - a) * deriv φ c := hnorm_eq
      _ ≤ (b - a) * ‖deriv φ c‖ := by
        simpa [Real.norm_eq_abs] using
          (mul_le_mul_of_nonneg_left (le_abs_self (deriv φ c)) hbapos)
      _ = (b - a) * ‖g (deriv f c)‖ := by simp [hderivφ]
      _ ≤ (b - a) * (‖g‖ * ‖deriv f c‖) := by
        exact mul_le_mul_of_nonneg_left (ContinuousLinearMap.le_opNorm g (deriv f c)) hbapos
      _ = (b - a) * ‖deriv f c‖ := by simp [hg_norm, mul_assoc]
