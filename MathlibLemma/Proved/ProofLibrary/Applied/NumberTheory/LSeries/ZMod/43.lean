import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ZMod.Odd.mul {N : ℕ} [NeZero N]
    {f g : ZMod N → ℂ} (hf : ∀ (a : ZMod N), f (-a) = -f a) (hg : ∀ (a : ZMod N), g (-a) = -g a) :
    (fun x ↦ f x * g x).Even := by
  have h_main : ∀ (x : ZMod N), (fun x ↦ f x * g x) (-x) = (fun x ↦ f x * g x) x := by
    intro x
    have h1 : (fun x ↦ f x * g x) (-x) = f (-x) * g (-x) := rfl
    have h2 : f (-x) = -f x := hf x
    have h3 : g (-x) = -g x := hg x
    have h4 : f (-x) * g (-x) = (-f x) * (-g x) := by rw [h2, h3]
    have h5 : (-f x : ℂ) * (-g x : ℂ) = f x * g x := by
      calc
        (-f x : ℂ) * (-g x : ℂ) = ((-1 : ℂ) * f x) * ((-1 : ℂ) * g x) := by ring_nf
        _ = (-1 : ℂ) * (-1 : ℂ) * (f x * g x) := by ring_nf
        _ = 1 * (f x * g x) := by
          norm_num [Complex.ext_iff, Complex.I_mul_I]
          <;>
          simp_all [Complex.ext_iff, Complex.I_mul_I]
          <;>
          norm_num
          <;>
          ring_nf
          <;>
          simp_all [Complex.ext_iff, Complex.I_mul_I]
          <;>
          norm_num
        _ = f x * g x := by ring_nf
    have h7 : (fun x ↦ f x * g x) x = f x * g x := rfl
    calc
      (fun x ↦ f x * g x) (-x) = f (-x) * g (-x) := by rw [h1]
      _ = (-f x) * (-g x) := by rw [h4]
      _ = f x * g x := by rw [h5]
      _ = (fun x ↦ f x * g x) x := by rw [h7]
  
  exact fun x => h_main x
