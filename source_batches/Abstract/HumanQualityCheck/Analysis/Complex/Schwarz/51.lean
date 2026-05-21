import Mathlib.Analysis.Complex.OpenMapping
import Mathlib.Analysis.Complex.CauchyIntegral

/-- A holomorphic function on the unit disk with real-valued image is constant. -/
lemma eqOn_const_of_real_valued_on_unitDisk
    {f : ℂ → ℂ}
    (hDiff : DifferentiableOn ℂ f (Metric.ball 0 1))
    (hReal : ∀ z ∈ Metric.ball 0 1, (f z).im = 0) :
    ∃ c : ℝ, Set.EqOn f (fun _ => (c : ℝ)) (Metric.ball 0 1) := by
  classical
  set U : Set ℂ := Metric.ball (0 : ℂ) 1

  have hUopen : IsOpen U := by
    simpa [U] using (isOpen_ball : IsOpen (Metric.ball (0 : ℂ) 1))
  have hA : AnalyticOnNhd ℂ f U :=
    (Complex.analyticOnNhd_iff_differentiableOn (f := f) (s := U) hUopen).2
      (by simpa [U] using hDiff)
  have hUpre : IsPreconnected U := by
    simpa [U] using (convex_ball (0 : ℂ) (1 : ℝ)).isPreconnected

  have hz0 : (0 : ℂ) ∈ U := by
    simpa [U] using (Metric.mem_ball_self (by norm_num : (0 : ℝ) < 1))
  have hf0im : (f 0).im = 0 := by simpa [U] using hReal 0 hz0

  rcases AnalyticOnNhd.is_constant_or_isOpen (g := f) (U := U) hA hUpre with hconst | hopen
  · rcases hconst with ⟨w, hw⟩
    have hwim : w.im = 0 := by
      have : f 0 = w := by simpa using (hw 0 hz0)
      simpa [this] using hf0im
    refine ⟨w.re, ?_⟩
    intro z hz
    have hw' : w = (w.re : ℂ) := by
      refine Complex.ext ?_ ?_
      · simp
      · simp [hwim]
    calc
      f z = w := hw z hz
      _ = (w.re : ℂ) := hw'
  ·
    exfalso
    have hImageOpen : IsOpen (f '' U) := hopen U (subset_rfl) hUopen
    have hf0 : f 0 ∈ f '' U := ⟨0, hz0, rfl⟩
    rcases Metric.mem_nhds_iff.mp (hImageOpen.mem_nhds hf0) with ⟨ε, hεpos, hεsub⟩
    have hεhalf_lt : (ε / 2) < ε := by linarith
    have hwball : (f 0 + (ε / 2 : ℂ) * Complex.I) ∈ Metric.ball (f 0) ε := by
      let a : ℂ := ((ε / 2 : ℝ) : ℂ) * Complex.I
      have hnorm : ‖a‖ = |ε| / 2 := by
        change ‖(((ε / 2 : ℝ) : ℂ) * Complex.I)‖ = |ε| / 2
        rw [norm_mul]
        -- `‖((ε/2):ℂ)‖ = |ε/2| = |ε|/2` and `‖I‖ = 1`
        simp [RCLike.norm_ofReal, abs_div]
      have hdist : dist (f 0 + a) (f 0) = ‖a‖ := by
        simp [dist_eq_norm, add_sub_cancel_left]
      have habs_half_lt : |ε| / 2 < ε := by
        simpa [abs_of_pos hεpos] using hεhalf_lt
      have : ‖a‖ < ε := by
        simpa [hnorm] using habs_half_lt
      have hdistlt : dist (f 0 + a) (f 0) < ε := by
        simpa [hdist] using this
      have hdistlt' : dist (f 0 + (ε / 2 : ℂ) * Complex.I) (f 0) < ε := by
        simpa [a] using hdistlt
      exact Metric.mem_ball.2 hdistlt'
    have hwimg : f 0 + (ε / 2 : ℂ) * Complex.I ∈ f '' U := hεsub hwball
    rcases hwimg with ⟨z, hzU, hzEq⟩
    have him0 : (f 0 + (ε / 2 : ℂ) * Complex.I).im = 0 := by
      -- it is in the image, hence equal to `f z` for some `z ∈ U`
      simpa [hzEq] using (hReal z (by simpa [U] using hzU))
    -- But this point has nonzero imaginary part.
    have hcalc : (f 0 + (ε / 2 : ℂ) * Complex.I).im = (f 0).im + ε / 2 := by
      simp
    have hhalf : (ε / 2 : ℝ) = 0 := by
      have : (f 0).im + ε / 2 = 0 := by simpa [hcalc] using him0
      linarith [hf0im, this]
    have hhalfpos : (0 : ℝ) < ε / 2 := by linarith [hεpos]
    have : (0 : ℝ) < 0 := by simpa [hhalf] using hhalfpos
    exact lt_irrefl _ this
