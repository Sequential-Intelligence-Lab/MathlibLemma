import Mathlib


variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_eq_of_forall_singleton
    [MeasurableSingletonClass Ω]
    {s : Set Ω} (hs : s.Finite) (hs' : s.Nonempty)
    {μ : Measure Ω}
    (hμ : IsProbabilityMeasure μ)
    (h : ∀ x ∈ s, μ {x} = ProbabilityTheory.uniformOn s {x}) :
    μ = ProbabilityTheory.uniformOn s := by
  classical

  have hs_finset : (↑hs.toFinset : Set Ω) = s := by
    simpa using hs.coe_toFinset

  have hμs : μ s = 1 := by
    have hsumμ : (∑ x ∈ hs.toFinset, μ {x}) = μ (hs.toFinset : Set Ω) := by
      simpa using (MeasureTheory.sum_measure_singleton (μ := μ) (s := hs.toFinset))
    have hsumU : (∑ x ∈ hs.toFinset, ProbabilityTheory.uniformOn s {x}) =
        ProbabilityTheory.uniformOn s (hs.toFinset : Set Ω) := by
      simpa using
        (MeasureTheory.sum_measure_singleton (μ := ProbabilityTheory.uniformOn s) (s := hs.toFinset))
    have : μ (hs.toFinset : Set Ω) = ProbabilityTheory.uniformOn s (hs.toFinset : Set Ω) := by
      calc
        μ (hs.toFinset : Set Ω) = ∑ x ∈ hs.toFinset, μ {x} := by
          simpa [hs_finset] using hsumμ.symm
        _ = ∑ x ∈ hs.toFinset, ProbabilityTheory.uniformOn s {x} := by
          refine Finset.sum_congr rfl ?_
          intro x hx
          refine h x ?_
          -- hx : x ∈ hs.toFinset
          simpa [hs_finset] using (show (x : Ω) ∈ (hs.toFinset : Set Ω) from hx)
        _ = ProbabilityTheory.uniformOn s (hs.toFinset : Set Ω) := by
          simpa using hsumU
    -- rewrite back to s
    have : μ s = ProbabilityTheory.uniformOn s s := by
      simpa [hs_finset] using this
    simpa [ProbabilityTheory.uniformOn_self hs hs'] using this

  have hμs_ne_top : μ s ≠ (⊤ : ENNReal) := by
    simpa [hμs] using (show (1 : ENNReal) ≠ (⊤ : ENNReal) by simp)

  have hμsc : μ sᶜ = 0 := by
    have hs_meas : MeasurableSet s := hs.measurableSet
    -- μ sᶜ = μ univ - μ s = 1 - 1 = 0
    calc
      μ sᶜ = μ Set.univ - μ s := by
        simpa using (MeasureTheory.measure_compl (μ := μ) hs_meas hμs_ne_top)
      _ = 0 := by
        simp [hμ.measure_univ, hμs]

  ext A hA
  -- reduce to A ∩ s, since μ is concentrated on s
  have hAμ : μ (A ∩ s) = μ A := by
    simpa [Set.inter_comm] using (MeasureTheory.measure_inter_conull (μ := μ) (s := A) (t := s) hμsc)
  have hAu : ProbabilityTheory.uniformOn s (A ∩ s) = ProbabilityTheory.uniformOn s A := by
    -- uniformOn s (s ∩ A) = uniformOn s A
    simpa [Set.inter_comm] using (ProbabilityTheory.uniformOn_inter_self (s := s) (t := A) hs)

  -- compute μ (s ∩ A) by summing singletons
  have hAs_fin : (s ∩ A).Finite := hs.inter_of_left A
  have hAs_finset : (↑hAs_fin.toFinset : Set Ω) = s ∩ A := by
    simpa using hAs_fin.coe_toFinset
  have hsumμ : (∑ x ∈ hAs_fin.toFinset, μ {x}) = μ (hAs_fin.toFinset : Set Ω) := by
    simpa using (MeasureTheory.sum_measure_singleton (μ := μ) (s := hAs_fin.toFinset))
  have hsumU : (∑ x ∈ hAs_fin.toFinset, ProbabilityTheory.uniformOn s {x}) =
      ProbabilityTheory.uniformOn s (hAs_fin.toFinset : Set Ω) := by
    simpa using
      (MeasureTheory.sum_measure_singleton (μ := ProbabilityTheory.uniformOn s) (s := hAs_fin.toFinset))

  have h_inter : μ (A ∩ s) = ProbabilityTheory.uniformOn s (A ∩ s) := by
    have h_inter' : μ (s ∩ A) = ProbabilityTheory.uniformOn s (s ∩ A) := by
      calc
        μ (s ∩ A) = μ (hAs_fin.toFinset : Set Ω) := by
          simpa [hAs_finset]
        _ = ∑ x ∈ hAs_fin.toFinset, μ {x} := by
          simpa using hsumμ.symm
        _ = ∑ x ∈ hAs_fin.toFinset, ProbabilityTheory.uniformOn s {x} := by
          refine Finset.sum_congr rfl ?_
          intro x hx
          refine h x ?_
          have : (x : Ω) ∈ (s ∩ A) := by
            simpa [hAs_finset] using (show (x : Ω) ∈ (hAs_fin.toFinset : Set Ω) from hx)
          exact this.1
        _ = ProbabilityTheory.uniformOn s (hAs_fin.toFinset : Set Ω) := by
          simpa using hsumU
        _ = ProbabilityTheory.uniformOn s (s ∩ A) := by
          simpa [hAs_finset]
    simpa [Set.inter_comm] using h_inter'

  calc
    μ A = μ (A ∩ s) := by simpa using hAμ.symm
    _ = ProbabilityTheory.uniformOn s (A ∩ s) := h_inter
    _ = ProbabilityTheory.uniformOn s A := by simpa using hAu
