import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ZMod.Even.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : f.Even) (hg : g.Even) :
    (fun x ↦ f x * g x).Even := by
  have h_main : ∀ (x : ZMod N), (fun x ↦ f x * g x) (-x) = (fun x ↦ f x * g x) x := by
    intro x
    have h1 : f (-x) = f x := hf x
    have h2 : g (-x) = g x := hg x
    simp only [Function.comp_apply]
    calc
      (fun x => f x * g x) (-x) = f (-x) * g (-x) := rfl
      _ = f x * g x := by rw [h1, h2]
      _ = (fun x => f x * g x) x := rfl
  
  exact h_main
