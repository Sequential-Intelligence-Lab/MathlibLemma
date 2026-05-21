import Mathlib

open scoped BigOperators

variable {Ω Ω' β γ ι ι' : Type*}
variable [MeasurableSpace Ω] [MeasurableSpace Ω'] {s t u A B : Set Ω}

/-! ### 1. Basic properties and characterizations of `uniformOn` -/

open ProbabilityTheory MeasureTheory
lemma uniformOn_prod_univ
    [MeasurableSingletonClass Ω] [MeasurableSingletonClass Ω']
    [Fintype Ω] [Fintype Ω'] :
    ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) =
      (ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
        (ProbabilityTheory.uniformOn (Set.univ : Set Ω')) := by
  classical
  -- Reduce to equality on all measurable sets.
  ext s hs
  -- Any set in a finite type is a finite union of singletons.
  have hsfin : s.Finite := s.toFinite
  let t : Finset (Ω × Ω') := hsfin.toFinset
  have hs_eq : (⋃ x ∈ t, ({x} : Set (Ω × Ω'))) = s := by
    ext x
    change (x ∈ (⋃ x ∈ t, ({x} : Set (Ω × Ω')))) ↔ x ∈ s
    constructor
    · intro hx
      rcases Set.mem_iUnion.1 hx with ⟨y, hy⟩
      rcases Set.mem_iUnion.1 hy with ⟨hyT, hx⟩
      have hxy : x = y := by simpa [Set.mem_singleton_iff] using hx
      have hyS : y ∈ s := by simpa [t] using hyT
      simpa [hxy] using hyS
    · intro hxS
      refine Set.mem_iUnion.2 ⟨x, ?_⟩
      refine Set.mem_iUnion.2 ?_
      have hxT : x ∈ t := by simpa [t] using hxS
      exact ⟨hxT, by simp [Set.mem_singleton_iff]⟩
  -- It suffices to check equality on singletons.
  have h_singleton :
      ∀ x : Ω × Ω',
        ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) ({x} : Set (Ω × Ω')) =
          ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
              (ProbabilityTheory.uniformOn (Set.univ : Set Ω'))) ({x} : Set (Ω × Ω')) := by
    rintro ⟨x, y⟩
    have hprod :
        ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
            (ProbabilityTheory.uniformOn (Set.univ : Set Ω')))
            ({(x, y)} : Set (Ω × Ω')) =
          ProbabilityTheory.uniformOn (Set.univ : Set Ω) ({x} : Set Ω) *
            ProbabilityTheory.uniformOn (Set.univ : Set Ω') ({y} : Set Ω') := by
      simpa [Set.singleton_prod_singleton] using
        (Measure.prod_prod
          (μ := ProbabilityTheory.uniformOn (Set.univ : Set Ω))
          (ν := ProbabilityTheory.uniformOn (Set.univ : Set Ω'))
          ({x} : Set Ω) ({y} : Set Ω'))
    -- Both sides are the same constant mass.
    have hinv :
        ((↑(Fintype.card Ω) : ENNReal) * (↑(Fintype.card Ω') : ENNReal))⁻¹ =
          (↑(Fintype.card Ω) : ENNReal)⁻¹ * (↑(Fintype.card Ω') : ENNReal)⁻¹ := by
      simpa using
        (ENNReal.mul_inv
          (a := (↑(Fintype.card Ω) : ENNReal))
          (b := (↑(Fintype.card Ω') : ENNReal))
          (ha := Or.inr (by simp))
          (hb := Or.inl (by simp)))
    simp [hprod, ProbabilityTheory.uniformOn_univ, Fintype.card_prod, hinv]
  -- Now sum over singletons.
  have hd : Set.PairwiseDisjoint (↑t : Set (Ω × Ω')) (fun x => ({x} : Set (Ω × Ω'))) := by
    intro a ha b hb hab
    refine Set.disjoint_left.2 ?_
    intro x hx hy
    have hxa : x = a := by simpa [Set.mem_singleton_iff] using hx
    have hxb : x = b := by simpa [Set.mem_singleton_iff] using hy
    exact hab (hxa.symm.trans hxb)
  have hm : ∀ x ∈ t, MeasurableSet ({x} : Set (Ω × Ω')) := by
    intro x hx
    exact measurableSet_singleton x
  -- Rewrite both measures on `s` as a sum over points, then compare termwise.
  have hμ : ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) s =
      Finset.sum t (fun x => ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) ({x} : Set (Ω × Ω'))) := by
    -- `hs` is not needed; measurability follows from singletons.
    simpa [hs_eq] using
      (measure_biUnion_finset (μ := ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')))
        (s := t) (f := fun x => ({x} : Set (Ω × Ω'))) hd hm)
  have hν :
      ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
          (ProbabilityTheory.uniformOn (Set.univ : Set Ω'))) s =
        Finset.sum t (fun x =>
          ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
            (ProbabilityTheory.uniformOn (Set.univ : Set Ω'))) ({x} : Set (Ω × Ω'))) := by
    simpa [hs_eq] using
      (measure_biUnion_finset
        (μ := (ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
          (ProbabilityTheory.uniformOn (Set.univ : Set Ω')))
        (s := t) (f := fun x => ({x} : Set (Ω × Ω'))) hd hm)
  -- Finish by rewriting both sides using these formulas.
  -- (Do it as a `calc` to avoid `simp` getting stuck.)
  calc
    ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) s
        = Finset.sum t (fun x =>
            ProbabilityTheory.uniformOn (Set.univ : Set (Ω × Ω')) ({x} : Set (Ω × Ω'))) :=
          hμ
    _ = Finset.sum t (fun x =>
          ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
            (ProbabilityTheory.uniformOn (Set.univ : Set Ω'))) ({x} : Set (Ω × Ω'))) := by
          refine Finset.sum_congr rfl (fun x hx => ?_)
          simpa using h_singleton x
    _ = ((ProbabilityTheory.uniformOn (Set.univ : Set Ω)).prod
          (ProbabilityTheory.uniformOn (Set.univ : Set Ω'))) s :=
          hν.symm

/-! ### 3. Independence and conditional probability with uniform measures -/

variable {α : Type*} [MeasurableSpace α]
