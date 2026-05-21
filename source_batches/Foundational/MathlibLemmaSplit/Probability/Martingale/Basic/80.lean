import Mathlib

theorem Supermartingale.min_martingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Supermartingale (fun i ω => Finset.inf (Finset.range (Nat.succ (Classical.choice (Classical.decEq ℕ)))) (fun n => f n ω)) ℱ μ := by
  sorry
