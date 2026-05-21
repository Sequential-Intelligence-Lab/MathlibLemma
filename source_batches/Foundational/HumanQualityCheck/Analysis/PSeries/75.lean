import Mathlib

namespace Real

lemma tendsto_sum_range_one_div_nat_succ_atTop_of_ge
    (a : ℕ) :
    Filter.Tendsto
      (fun n => ∑ i ∈ Finset.Icc a n, (1 / (i : ℝ)))
      Filter.atTop
      (Filter.atTop : Filter ℝ) := by
  have h_harmonic := Real.tendsto_sum_range_one_div_nat_succ_atTop
  apply Filter.Tendsto.congr' (f₁ := fun n ↦ (∑ i ∈ Finset.range (n + 1), (1 / (i : ℝ))) - ∑ i ∈ Finset.range a, (1 / (i : ℝ)))
  · filter_upwards [Filter.eventually_ge_atTop a] with n hn
    rw [← Finset.Ico_succ_right_eq_Icc]
    rw [Nat.add_one]
    simp only [Nat.succ_eq_add_one]
    rw [Finset.sum_range_sub_sum_range (Nat.le_succ_of_le hn)]
    apply Finset.sum_congr _ (fun _ _ => rfl)
    ext x
    simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
    tauto
  · simp_rw [sub_eq_add_neg]
    apply Filter.tendsto_atTop_add_const_right
    apply Filter.Tendsto.congr _ h_harmonic
    intro x
    rw [Finset.sum_range_succ']
    simp

end Real
