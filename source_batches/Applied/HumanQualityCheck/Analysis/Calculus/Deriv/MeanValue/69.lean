import Mathlib

lemma deriv_strictAnti_of_concave {f : ℝ → ℝ} {a b : ℝ}
    (hfC : ContinuousOn f (Set.Icc a b))
    (hconc : StrictConcaveOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    StrictAntiOn (fun x => deriv f x) (Set.Ioo a b) := by
  have hconc' : StrictConcaveOn ℝ (Set.Ioo a b) f := by
    refine ⟨convex_Ioo a b, ?_⟩
    intro x hx y hy hxy a' b' ha' hb' hab'
    have hx' : x ∈ Set.Icc a b := ⟨le_of_lt hx.1, le_of_lt hx.2⟩
    have hy' : y ∈ Set.Icc a b := ⟨le_of_lt hy.1, le_of_lt hy.2⟩
    exact hconc.2 hx' hy' hxy ha' hb' hab'

  have hfd' : ∀ x ∈ Set.Ioo a b, DifferentiableAt ℝ f x := by
    intro x hx
    exact hfd.differentiableAt (isOpen_Ioo.mem_nhds hx)

  simpa using (StrictConcaveOn.strictAntiOn_deriv (S := Set.Ioo a b) (f := f) hconc' hfd')
