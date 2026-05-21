import Mathlib

lemma Real.rpow_add_rpow_le_three {p : ℝ} {a b c : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hp1 : 1 ≤ p) :
    (a ^ p + b ^ p + c ^ p) ^ (1 / p) ≤ a + b + c := by
  have hp_pos : 0 < p := lt_of_lt_of_le zero_lt_one hp1
  have hp0 : p ≠ 0 := ne_of_gt hp_pos
  have hsumabc : 0 ≤ a + b + c := add_nonneg (add_nonneg ha hb) hc
  have hbase_nonneg : 0 ≤ a ^ p + b ^ p + c ^ p := by
    refine add_nonneg (add_nonneg ?_ ?_) ?_
    · exact Real.rpow_nonneg ha p
    · exact Real.rpow_nonneg hb p
    · exact Real.rpow_nonneg hc p

  have hpow_le : a ^ p + b ^ p + c ^ p ≤ (a + b + c) ^ p := by
    have hab : a ^ p + b ^ p ≤ (a + b) ^ p := Real.add_rpow_le_rpow_add ha hb hp1
    have habc : (a + b) ^ p + c ^ p ≤ (a + b + c) ^ p := by
      simpa [add_assoc] using
        (Real.add_rpow_le_rpow_add (a := a + b) (b := c) (by linarith [ha, hb]) hc hp1)
    have h1 : a ^ p + b ^ p + c ^ p ≤ (a + b) ^ p + c ^ p := by linarith
    exact le_trans h1 habc

  have hmono : 0 ≤ p⁻¹ := inv_nonneg.2 (le_of_lt hp_pos)
  have h : (a ^ p + b ^ p + c ^ p) ^ p⁻¹ ≤ ((a + b + c) ^ p) ^ p⁻¹ :=
    Real.rpow_le_rpow hbase_nonneg hpow_le hmono

  have hrhs : ((a + b + c) ^ p) ^ p⁻¹ = a + b + c := by
    have hpp : p * p⁻¹ = (1 : ℝ) := by simp [hp0]
    calc
      ((a + b + c) ^ p) ^ p⁻¹ = (a + b + c) ^ (p * p⁻¹) :=
        (Real.rpow_mul hsumabc p p⁻¹).symm
      _ = (a + b + c) ^ (1 : ℝ) := by simp [hpp]
      _ = a + b + c := by simp

  simpa [one_div, hrhs] using h
