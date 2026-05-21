import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

def zipWith {α β γ} (f : α → β → γ) (s : ℕ → α) (t : ℕ → β) : ℕ → γ :=
  fun n ↦ f (s n) (t n)

lemma zipWith_comm
    (f : α → β → γ) (g : β → α → γ)
    (hcomm : ∀ a b, f a b = g b a)
    (s : ℕ → α) (t : ℕ → β) :
    zipWith f s t = zipWith g t s := by
  have h_main : ∀ n, (zipWith f s t) n = (zipWith g t s) n := by
    intro n
    simp only [zipWith]
    have h₁ : f (s n) (t n) = g (t n) (s n) := by
      apply hcomm
    rw [h₁]
    <;> simp [zipWith]
    <;> rfl
  
  have h_final : zipWith f s t = zipWith g t s := by
    funext n
    apply h_main
  
  apply h_final
