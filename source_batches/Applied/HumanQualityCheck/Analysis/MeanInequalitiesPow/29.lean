import Mathlib

open MeasureTheory

lemma Real.integral_add_rpow_le_rpow_add
    {α : Type _} [MeasurableSpace α]
    {μ : Measure α} {p : ℝ} (hp1 : 1 ≤ p)
    {f g : α → ℝ} (hf : Measurable f) (hg : Measurable g)
    (hf0 : ∀ᵐ x ∂μ, 0 ≤ f x) (hg0 : ∀ᵐ x ∂μ, 0 ≤ g x) :
    ∫ x, (f x) ^ p + (g x) ^ p ∂μ ≤
      ∫ x, (f x + g x) ^ p ∂μ := by
  have hp0 : 0 ≤ p := (show (0 : ℝ) ≤ 1 by norm_num) |>.trans hp1

  have h_nonneg_left : 0 ≤ᵐ[μ] fun x => (f x) ^ p + (g x) ^ p := by
    filter_upwards [hf0, hg0] with x hfx hgx
    exact add_nonneg (Real.rpow_nonneg hfx p) (Real.rpow_nonneg hgx p)

  have h_le : (fun x => (f x) ^ p + (g x) ^ p) ≤ᵐ[μ] fun x => (f x + g x) ^ p := by
    filter_upwards [hf0, hg0] with x hfx hgx
    simpa [add_comm, add_left_comm, add_assoc] using add_rpow_le_rpow_add hfx hgx hp1

  by_cases hgi : Integrable (fun x => (f x + g x) ^ p) μ
  · exact integral_mono_of_nonneg h_nonneg_left hgi h_le
  ·
    have hfi : ¬ Integrable (fun x => (f x) ^ p + (g x) ^ p) μ := by
      intro hfi

      -- Show the RHS would be integrable, contradicting `hgi`.
      have hmeas_right : Measurable fun x => (f x + g x) ^ p := (hf.add hg).pow_const p
      have haesm_right : AEStronglyMeasurable (fun x => (f x + g x) ^ p) μ :=
        hmeas_right.aestronglyMeasurable

      have hbound : ∀ᵐ x ∂μ, ‖(f x + g x) ^ p‖ ≤ (2 : ℝ) ^ p * ((f x) ^ p + (g x) ^ p) := by
        filter_upwards [hf0, hg0] with x hfx hgx
        have hsum0 : 0 ≤ f x + g x := add_nonneg hfx hgx
        have hmax0 : 0 ≤ max (f x) (g x) := le_trans hfx (le_max_left _ _)
        have hsum_le : f x + g x ≤ 2 * max (f x) (g x) := by
          have h1 : f x ≤ max (f x) (g x) := le_max_left _ _
          have h2 : g x ≤ max (f x) (g x) := le_max_right _ _
          have : f x + g x ≤ max (f x) (g x) + max (f x) (g x) := add_le_add h1 h2
          simpa [two_mul, add_assoc, add_comm, add_left_comm] using this

        have hmain : (f x + g x) ^ p ≤ (2 : ℝ) ^ p * ((f x) ^ p + (g x) ^ p) := by
          calc
            (f x + g x) ^ p ≤ (2 * max (f x) (g x)) ^ p :=
              Real.rpow_le_rpow hsum0 hsum_le hp0
            _ = (2 : ℝ) ^ p * (max (f x) (g x)) ^ p := by
              -- expand the power of a product
              simpa [mul_assoc] using (Real.mul_rpow (show (0 : ℝ) ≤ 2 by norm_num) hmax0 (z := p))
            _ ≤ (2 : ℝ) ^ p * ((f x) ^ p + (g x) ^ p) := by
              have hmaxp : (max (f x) (g x)) ^ p ≤ (f x) ^ p + (g x) ^ p := by
                by_cases hfg' : f x ≤ g x
                · have : (max (f x) (g x)) ^ p = (g x) ^ p := by
                    simp [max_eq_right hfg']
                  -- `g^p ≤ f^p + g^p`
                  have hg_le : (g x) ^ p ≤ (f x) ^ p + (g x) ^ p := by
                    simpa [add_comm] using
                      (le_add_of_nonneg_right (Real.rpow_nonneg hfx p) (a := (g x) ^ p))
                  simpa [this] using hg_le
                · have hgf' : g x ≤ f x := le_of_not_ge hfg'
                  have : (max (f x) (g x)) ^ p = (f x) ^ p := by
                    simp [max_eq_left hgf']
                  -- `f^p ≤ f^p + g^p`
                  have hf_le : (f x) ^ p ≤ (f x) ^ p + (g x) ^ p :=
                    le_add_of_nonneg_right (Real.rpow_nonneg hgx p) (a := (f x) ^ p)
                  simpa [this] using hf_le
              exact mul_le_mul_of_nonneg_left hmaxp (Real.rpow_nonneg (show (0 : ℝ) ≤ 2 by norm_num) p)

        have hnorm0 : 0 ≤ (f x + g x) ^ p := Real.rpow_nonneg hsum0 p
        simpa [Real.norm_of_nonneg hnorm0] using hmain

      have hbound_int : Integrable (fun x => (2 : ℝ) ^ p * ((f x) ^ p + (g x) ^ p)) μ :=
        hfi.const_mul ((2 : ℝ) ^ p)
      have : Integrable (fun x => (f x + g x) ^ p) μ :=
        Integrable.mono' hbound_int haesm_right hbound
      exact hgi this

    -- If the LHS is not integrable, its integral is `0`; same for the RHS.
    simp [integral_undef hfi, integral_undef hgi]
