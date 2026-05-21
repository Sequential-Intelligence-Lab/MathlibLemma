import Mathlib

/-! 1. Variants / complements around AM-GM and Jensen-style results -/

open BigOperators

namespace ENNReal

theorem Lp_le_Lq_finset
    {ι : Type*} (s : Finset ι) (f : ι → ℝ≥0∞)
    {p q : ℝ} (hp : 1 ≤ p) (hpq : p ≤ q)
    (hf : ∀ i ∈ s, f i < ⊤) :
    (∑ i ∈ s, f i ^ q) ^ (1 / q)
      ≤ (∑ i ∈ s, f i ^ p) ^ (1 / p) := by
  classical
  have hp_pos : 0 < p := lt_of_lt_of_le zero_lt_one hp
  have hq_pos : 0 < q := lt_of_lt_of_le hp_pos hpq
  refine Finset.induction_on s ?_ ?_
  · have hqinv_pos : 0 < (q⁻¹ : ℝ) := inv_pos.mpr hq_pos
    have hpinv_pos : 0 < (p⁻¹ : ℝ) := inv_pos.mpr hp_pos
    simp [one_div, hqinv_pos, hpinv_pos]
  · intro i s hi ih
    -- Abbreviate partial sums.
    set Sq : ℝ≥0∞ := ∑ j ∈ s, f j ^ q
    set Sp : ℝ≥0∞ := ∑ j ∈ s, f j ^ p
    have ih' : Sq ^ (q⁻¹ : ℝ) ≤ Sp ^ (p⁻¹ : ℝ) := by
      simpa [Sq, Sp, one_div] using ih

    have hSq : (Sq ^ (q⁻¹ : ℝ)) ^ q = Sq := by
      simp [hq_pos.ne']

    have hSp : (Sp ^ (p⁻¹ : ℝ)) ^ p = Sp := by
      simp [hp_pos.ne']

    -- Step 1: apply the two-term Lp-Lq inequality to `Sq^(1/q)` and `f i`.
    have h_two :
        (((Sq ^ (q⁻¹ : ℝ)) ^ q + (f i) ^ q) ^ (q⁻¹ : ℝ))
          ≤ (((Sq ^ (q⁻¹ : ℝ)) ^ p + (f i) ^ p) ^ (p⁻¹ : ℝ)) := by
      simpa [one_div] using ENNReal.rpow_add_rpow_le (Sq ^ (q⁻¹ : ℝ)) (f i) hp_pos hpq

    -- Step 2: use the inductive hypothesis to bound `((Sq^(1/q))^p)` by `Sp`.
    have h_a_p : (Sq ^ (q⁻¹ : ℝ)) ^ p ≤ Sp := by
      have : (Sq ^ (q⁻¹ : ℝ)) ^ p ≤ (Sp ^ (p⁻¹ : ℝ)) ^ p :=
        ENNReal.rpow_le_rpow ih' (by linarith [hp])
      simpa [hSp] using this

    have h_p_add : (Sq ^ (q⁻¹ : ℝ)) ^ p + (f i) ^ p ≤ Sp + (f i) ^ p :=
      add_le_add_right h_a_p ((f i) ^ p)

    have h_mono :
        (((Sq ^ (q⁻¹ : ℝ)) ^ p + (f i) ^ p) ^ (p⁻¹ : ℝ))
          ≤ ((Sp + (f i) ^ p) ^ (p⁻¹ : ℝ)) :=
      ENNReal.rpow_le_rpow h_p_add (inv_nonneg.mpr hp_pos.le)

    -- Put everything together and rewrite sums over `insert`.
    calc
      (∑ j ∈ insert i s, f j ^ q) ^ (1 / q)
          = (f i ^ q + Sq) ^ (q⁻¹ : ℝ) := by
          simp [Sq, one_div, Finset.sum_insert hi]
      _ = ((Sq ^ (q⁻¹ : ℝ)) ^ q + (f i) ^ q) ^ (q⁻¹ : ℝ) := by
        simp [hSq, add_comm]
      _ ≤ ((Sq ^ (q⁻¹ : ℝ)) ^ p + (f i) ^ p) ^ (p⁻¹ : ℝ) := h_two
      _ ≤ (Sp + (f i) ^ p) ^ (p⁻¹ : ℝ) := h_mono
      _ = (∑ j ∈ insert i s, f j ^ p) ^ (1 / p) := by
        simp [Sp, one_div, Finset.sum_insert hi, add_comm]

end ENNReal
