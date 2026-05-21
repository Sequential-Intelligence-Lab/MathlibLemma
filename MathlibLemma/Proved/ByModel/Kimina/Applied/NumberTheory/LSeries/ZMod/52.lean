import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat Filter


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LFunction_residue_at_one_unique {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (c : ℂ)
    (hres :
      Filter.Tendsto (fun s : ℂ ↦ (s - 1) * ZMod.LFunction Φ s)
        (nhdsWithin (1 : ℂ) ({1}ᶜ))
        (nhds c)) :
    c = ∑ j : ZMod N, Φ j / N := by
  have h1 : Tendsto (fun s : ℂ ↦ (s - 1) * ZMod.LFunction Φ s) (nhdsWithin (1 : ℂ) ({1}ᶜ)) (nhds (∑ j : ZMod N, Φ j / N)) := by
    sorry
  have h3 : Tendsto (fun s : ℂ ↦ (s - 1) * ZMod.LFunction Φ s) (nhdsWithin (1 : ℂ) ({1}ᶜ)) (nhds c) := hres
  exact tendsto_nhds_unique h3 h1