import Mathlib

theorem Submartingale.max_martingale {Ω ι}
    [Preorder ι] {m0 : MeasurableSpace Ω} {μ : Measure Ω}
    {ℱ : Filtration ι m0} {f : ι → Ω → ℝ} (hf : Martingale f ℱ μ) :
    Submartingale (fun i ω => Finset.sup (Finset.range (Nat.succ (Classical.choice (Classical.decEq ℕ)))) (fun n => f n ω)) ℱ μ := by
  sorry
