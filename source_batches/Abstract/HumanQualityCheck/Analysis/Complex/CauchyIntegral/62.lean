import Mathlib

open MeasureTheory

/-! ### Complex-analytic / measure / topology interaction lemmas -/

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-! #### Rectangle / annulus / circle integral related lemmas -/

/-- If two functions are analytic on a ball and agree almost everywhere on that ball,
then they agree on the whole ball. -/
lemma AnalyticOn.eq_of_eqOn_ball
    {f g : ℂ → E} {c : ℂ} {R : ℝ}
    (hf : AnalyticOn ℂ f (Metric.ball c R))
    (hg : AnalyticOn ℂ g (Metric.ball c R))
    (hR : 0 < R)
    (hfg : ∀ᵐ z, z ∈ Metric.ball c R → f z = g z) :
    Set.EqOn f g (Metric.ball c R) :=
by
  classical
  set t : Set ℂ := Metric.ball c R
  have ht_open : IsOpen t := by
    simpa [t] using (isOpen_ball : IsOpen (Metric.ball c R))

  -- Work with the set of points in the ball where the functions agree.
  set s : Set ℂ := {z | z ∈ t ∧ f z = g z}
  have hs_eq : Set.EqOn f g s := by
    intro z hz
    exact hz.2
  have hst : s ⊆ t := by
    intro z hz
    exact hz.1

  have hfcont : ContinuousOn f t := hf.continuousOn
  have hgcont : ContinuousOn g t := hg.continuousOn

  -- The exceptional set `{z | z ∈ t ∧ f z ≠ g z}` is null.
  have hnull : volume {z : ℂ | z ∈ t ∧ f z ≠ g z} = 0 := by
    have : volume {z : ℂ | ¬ (z ∈ t → f z = g z)} = 0 :=
      (MeasureTheory.ae_iff (μ := (MeasureTheory.volume : MeasureTheory.Measure ℂ))
            (p := fun z : ℂ => z ∈ t → f z = g z)).1 hfg
    simpa [_root_.not_imp, t, and_left_comm, and_assoc, and_comm] using this

  -- Show `t ⊆ closure s` using that a null set cannot contain a nonempty open set.
  have hts : t ⊆ closure s := by
    intro x hx
    -- Use the characterization of closure by intersection with neighborhoods.
    refine mem_closure_iff.2 ?_
    intro o ho hx_o
    -- Consider the open neighborhood inside the ball.
    have hAopen : IsOpen (o ∩ t) := ho.inter ht_open
    have hAne : (o ∩ t).Nonempty := ⟨x, hx_o, hx⟩
    have hApos : 0 < (MeasureTheory.volume : MeasureTheory.Measure ℂ) (o ∩ t) :=
      hAopen.measure_pos MeasureTheory.volume hAne
    -- If `o ∩ t ⊆ {z | z ∈ t ∧ f z ≠ g z}`, then `o ∩ t` would have measure `0`.
    have hnot_subset : ¬ (o ∩ t ⊆ {z : ℂ | z ∈ t ∧ f z ≠ g z}) := by
      intro hsub
      have : (MeasureTheory.volume : MeasureTheory.Measure ℂ) (o ∩ t) = 0 :=
        measure_mono_null hsub hnull
      exact hApos.ne' this
    rcases Set.not_subset.mp hnot_subset with ⟨z, hzA, hznot⟩
    have hz_t : z ∈ t := hzA.2
    have hzeq : f z = g z := by
      by_contra hneq
      exact hznot ⟨hz_t, hneq⟩
    refine ⟨z, ?_⟩
    exact ⟨hzA.1, ⟨hz_t, hzeq⟩⟩

  -- Now extend equality from `s` to `t` by continuity.
  exact Set.EqOn.of_subset_closure hs_eq hfcont hgcont hst hts
