import Mathlib

open MeasureTheory Filter

lemma integrable_upcrossingsBefore'
    {Ω : Type _} [m0 : MeasurableSpace Ω] (μ : Measure Ω)
    [IsFiniteMeasure μ]
    {ℱ : Filtration ℕ m0}
    {a b : ℝ} {f : ℕ → Ω → ℝ}
    (hf : Adapted ℱ f) :
    ∀ N, Integrable (fun ω => (upcrossingsBefore a b f N ω : ℝ)) μ := by
  intro N
  by_cases hab : a < b
  · simpa using (hf.integrable_upcrossingsBefore (μ := μ) (a := a) (b := b) (f := f) (N := N) hab)
  · let u (n : ℕ) (ω : Ω) := upperCrossingTime a b f N n ω

    have h_mono : ∀ ω, Monotone (fun n ↦ u n ω) := fun ω n m hnm ↦ upperCrossingTime_mono hnm

    have h_u_meas : ∀ n, Measurable (u n) := sorry

    let is_stutter (ω : Ω) := ∃ n ∈ Finset.range N, u n ω < N ∧ u (n + 1) ω = u n ω

    have h_meas_stutter : MeasurableSet {ω | is_stutter ω} := by
      simp only [is_stutter]
      refine MeasurableSet.biUnion (Set.to_countable _) (fun n _ => ?_)
      apply MeasurableSet.inter
      · exact measurableSet_lt (h_u_meas n) measurable_const
      · exact measurableSet_eq_fun (h_u_meas _) (h_u_meas _)

    let target (ω : Ω) : ℕ := if is_stutter ω then 0 else (Finset.range N).sup (fun n ↦ if u n ω < N then n else 0)

    have h_target_meas : Measurable target := by
      apply Measurable.ite h_meas_stutter measurable_const
      apply Finset.induction_on (Finset.range N)
      · simp; exact measurable_const
      · intro n s _ ih
        simp
        apply Measurable.max _ ih
        apply Measurable.ite (measurableSet_lt (h_u_meas n) measurable_const) measurable_const measurable_const

    have h_eq : ∀ ω, upcrossingsBefore a b f N ω = target ω := by
      intro ω
      simp only [target, is_stutter]
      by_cases h_st : is_stutter ω
      · rw [if_pos h_st]
        obtain ⟨k, hk_range, hk_lt, hk_eq⟩ := h_st
        have h_loop : ∀ m ≥ k, u m ω = u k ω := by
          intro m hm
          induction m, hm using Nat.le_induction with
          | base => rfl
          | succ m _ ih =>
             have step_m : u (m + 1) ω = hittingBtwn f (Set.Ici b) (hittingBtwn f (Set.Iic a) (u m ω) N ω) N ω := by
               simp [u, upperCrossingTime_succ_eq, lowerCrossingTime]
             have step_k : u (k + 1) ω = hittingBtwn f (Set.Ici b) (hittingBtwn f (Set.Iic a) (u k ω) N ω) N ω := by
               simp [u, upperCrossingTime_succ_eq, lowerCrossingTime]
             rw [ih, ← step_k, hk_eq] at step_m
             exact step_m

        have h_unbdd : ¬ BddAbove {n | u n ω < N} := by
          rw [not_bddAbove_iff]
          intro x
          use (max x k) + 1
          constructor
          · rw [h_loop _ (le_trans (le_max_right x k) (Nat.le_succ _))]
            exact hk_lt
          · apply Nat.lt_succ_of_le; apply le_max_left

        rw [upcrossingsBefore, csSup_of_not_bddAbove h_unbdd]

      · rw [if_neg h_st]
        push_neg at h_st
        have h_strict : ∀ n < N, u n ω < N → u n ω < u (n + 1) ω := by
           intro n hn_lt hn_val
           rw [Finset.mem_range] at hn_lt
           exact lt_of_le_of_ne (h_mono ω (Nat.le_succ n)) (fun h => h_st n hn_lt hn_val h.symm)

        have h_growth : ∀ n, u n ω < N → n ≤ u n ω := by
          intro n hn
          induction n with
          | zero => exact Nat.zero_le _
          | succ n ih =>
             have prev_lt : u n ω < N := lt_of_le_of_lt (h_mono ω (Nat.le_succ _)) hn
             have prev_le : n ≤ u n ω := ih prev_lt
             have n_lt_N : n < N := lt_of_le_of_lt prev_le prev_lt
             exact Nat.succ_le_of_lt (lt_of_le_of_lt prev_le (h_strict n n_lt_N prev_lt))

        let S := {n | u n ω < N}
        have h_S_sub : S ⊆ Finset.range N := by
           intro n hn
           dsimp only [S, Set.mem_setOf_eq] at hn
           rw [Finset.mem_range]
           exact lt_of_le_of_lt (h_growth n hn) hn

        rw [upcrossingsBefore]

        apply le_antisymm
        · have h_bdd : BddAbove S := by
             use N; intro n hn; exact le_of_lt (Finset.mem_range.mp (h_S_sub hn))
          by_cases h_emp : S = ∅
          · rw [h_emp, sSup_empty]; simp only [zero_le]
          · have non_emp : S.Nonempty := Set.nonempty_iff_ne_empty.mpr h_emp
            have mem_sup : sSup S ∈ S := Nat.sSup_mem non_emp h_bdd
            apply Finset.le_sup (f := fun n => if u n ω < N then n else 0)
            · exact h_S_sub mem_sup
            · rw [if_pos mem_sup]

        · apply Finset.sup_le
          intro n hn
          split_ifs with h_cond
          · apply le_csSup
            · use N; intro m hm; exact le_of_lt (Finset.mem_range.mp (h_S_sub hm))
            · exact h_cond
          · exact zero_le _

    have h_target_real_meas : Measurable (fun ω => (target ω : ℝ)) := by
        apply Measurable.comp _ h_target_meas
        -- Measurable cast
        exact measurable_of_countable _

    apply Integrable.mono (g := fun _ => (N : ℝ)) (integrable_const N)
    · exact (MeasureTheory.Measurable.congr h_target_real_meas h_eq).aestronglyMeasurable
    · apply Filter.eventually_of_forall
      intro ω
      rw [h_eq, Real.norm_eq_abs, abs_of_nonneg (Nat.cast_nonneg _)]
      rw [target]
      split_ifs
      · simp
      · apply Nat.cast_le.mpr
        apply Finset.sup_le
        intro n hn
        split_ifs
        · exact le_of_lt (Finset.mem_range.mp hn)
        · exact Nat.zero_le _
