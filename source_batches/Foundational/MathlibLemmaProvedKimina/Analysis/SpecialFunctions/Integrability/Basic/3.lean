import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open MeasureTheory

theorem intervalIntegrable_zpow_of_nonneg
    {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {n : ℤ}
    (hpos : 0 ≤ n) :
    IntervalIntegrable (fun x => x ^ n) μ a b := by
  have hn : ∃ k : ℕ, n = ↑k := by
    have h1 : n ≥ 0 := by omega
    refine ⟨n.toNat, by omega⟩
  rcases hn with ⟨k, hk⟩
  have h5 : Continuous (fun x : ℝ => (x : ℝ) ^ k) := by
    continuity
  have h7 : ContinuousOn (fun x : ℝ => (x : ℝ) ^ k) (Set.Icc (min a b) (max a b)) := by
    apply h5.continuousOn
  have h8 : IntervalIntegrable (fun x : ℝ => (x : ℝ) ^ k) μ a b := by
    apply ContinuousOn.intervalIntegrable
    exact h7
  have eq : (fun x : ℝ => x ^ n) = (fun x : ℝ => (x : ℝ) ^ k) := by
    funext x
    rw [show n = (k : ℤ) by linarith [hk]]
    all_goals simp [zpow_ofNat]
  rw [eq]
  exact h8