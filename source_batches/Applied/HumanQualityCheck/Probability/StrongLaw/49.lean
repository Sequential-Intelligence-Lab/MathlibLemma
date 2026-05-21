import Mathlib
import Mathlib.Algebra.Order.Floor.Semiring

/-! #### Measure / probability / truncation / integrability -/

open Filter
open scoped Topology

lemma tendsto_floor_pow_div_pow {c : ℝ} (hc : 1 < c) :
    Tendsto (fun n : ℕ => (⌊c^n⌋₊ : ℝ) / c^n) atTop (𝓝 (1 : ℝ)) := by
  have hpow : Tendsto (fun n : ℕ => c ^ n) atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt hc
  have h_inv : Tendsto (fun n : ℕ => (1 : ℝ) / c ^ n) atTop (𝓝 (0 : ℝ)) := by
    simpa [one_div] using (tendsto_inv_atTop_zero.comp hpow)

  have h_lower : Tendsto (fun n : ℕ => (1 : ℝ) - (1 : ℝ) / c ^ n) atTop (𝓝 (1 : ℝ)) := by
    simpa using (tendsto_const_nhds.sub h_inv)

  refine
    tendsto_of_tendsto_of_tendsto_of_le_of_le h_lower tendsto_const_nhds
      (fun n => ?_)
      (fun n => ?_)
  · -- lower bound
    have hpos : 0 < c ^ n := by positivity
    have hlt : c ^ n < (⌊c ^ n⌋₊ : ℝ) + 1 := by
      simpa using (Nat.lt_floor_add_one (c ^ n))
    have hlt_div : 1 < ((⌊c ^ n⌋₊ : ℝ) + 1) / c ^ n := by
      simpa [div_self (ne_of_gt hpos)] using (div_lt_div_of_pos_right hlt hpos)
    have hlt_div' : 1 < (⌊c ^ n⌋₊ : ℝ) / c ^ n + (1 : ℝ) / c ^ n := by
      simpa [add_div] using hlt_div
    exact le_of_lt ((sub_lt_iff_lt_add).2 hlt_div')
  · -- upper bound
    have hpos : 0 < c ^ n := by positivity
    have hfloor : (⌊c ^ n⌋₊ : ℝ) ≤ c ^ n := by
      exact Nat.floor_le (by positivity)
    have hdiv : (⌊c ^ n⌋₊ : ℝ) / c ^ n ≤ c ^ n / c ^ n :=
      div_le_div_of_nonneg_right hfloor (le_of_lt hpos)
    simpa [div_self (ne_of_gt hpos)] using hdiv
