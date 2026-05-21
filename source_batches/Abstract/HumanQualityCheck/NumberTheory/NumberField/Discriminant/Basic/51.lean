import Mathlib

open scoped Classical
open NumberField

/-- A lemma stating that any number field with trivial unit group has small degree. -/
lemma finrank_le_of_finite_unit_group
    (K : Type*) [Field K] [NumberField K]
    [Fintype (Units (𝓞 K))] :
    Module.finrank ℚ K ≤ 2 := by
  classical
  let M := Additive ((𝓞 K)ˣ ⧸ NumberField.Units.torsion K)
  have hIsTorsion : Module.IsTorsion ℤ M := by
    intro x
    have hx : IsOfFinAddOrder x := isOfFinAddOrder_of_finite x
    obtain ⟨n, hnpos, hn⟩ := hx.exists_nsmul_eq_zero
    refine ⟨⟨(n : ℤ), ?_⟩, ?_⟩
    · refine (mem_nonZeroDivisors_iff_ne_zero).2 ?_
      exact_mod_cast (Nat.ne_of_gt hnpos)
    · simpa using hn

  have hfinrank0 : Module.finrank ℤ M = 0 :=
    (Module.finrank_eq_zero_iff_isTorsion (R := ℤ) (M := M)).2 hIsTorsion
  have h_rank : NumberField.Units.rank K = 0 := by
    have hr : NumberField.Units.rank K = Module.finrank ℤ M := by
      simpa using (NumberField.Units.rank_modTorsion (K := K)).symm
    simpa [hr, hfinrank0]
  have h_card : Fintype.card (InfinitePlace K) = 1 := by
    have hsub : Fintype.card (InfinitePlace K) - 1 = 0 := by
      simpa [NumberField.Units.rank] using h_rank
    have hle : Fintype.card (InfinitePlace K) ≤ 1 := Nat.sub_eq_zero_iff_le.mp hsub
    have hge : 1 ≤ Fintype.card (InfinitePlace K) :=
      Nat.one_le_of_lt (Fintype.card_pos)
    exact Nat.le_antisymm hle hge
  rw [← NumberField.InfinitePlace.sum_mult_eq (K := K)]
  have huniq : ∃ w : InfinitePlace K, ∀ w' : InfinitePlace K, w' = w :=
    (Fintype.card_eq_one_iff).1 h_card
  rcases huniq with ⟨w, hw⟩
  have huniv : (Finset.univ : Finset (InfinitePlace K)) = {w} := by
    ext w'
    simp [hw w']
  have hmult : NumberField.InfinitePlace.mult w ≤ 2 := by
    by_cases hreal : NumberField.InfinitePlace.IsReal w
    · simp [NumberField.InfinitePlace.mult, hreal]
    · simp [NumberField.InfinitePlace.mult, hreal]
  simpa [huniv] using hmult
