import Mathlib

lemma gronwallBound_strictMono_in_x_of_posK {δ K ε : ℝ} (hK : 0 < K) (hδ : 0 ≤ δ) (hε : 0 ≤ ε) :
    StrictMono (fun x => gronwallBound δ K ε x) := by
  sorry
