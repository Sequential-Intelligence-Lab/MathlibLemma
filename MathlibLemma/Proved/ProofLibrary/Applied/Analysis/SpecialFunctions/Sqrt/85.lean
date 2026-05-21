import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_odd_comp_sq {f : ℝ → ℝ} (hf : Function.Odd f) :
    Function.Even (fun x => √(f x ^ 2)) := by
  have h_main : ∀ (x : ℝ), √(f (-x) ^ 2) = √(f x ^ 2) := by
    intro x
    have h1 : f (-x) = -f x := by
      -- Since f is odd, f(-x) = -f(x)
      have h2 := hf x
      simp [Function.Odd] at h2 ⊢
      <;> linarith
    have h2 : f (-x) ^ 2 = f x ^ 2 := by
      -- Squaring both sides, we get (f(-x))^2 = (-f(x))^2 = (f(x))^2
      calc
        f (-x) ^ 2 = (-f x) ^ 2 := by rw [h1]
        _ = f x ^ 2 := by ring
    -- Taking square roots of both sides, we get sqrt((f(-x))^2) = sqrt((f(x))^2)
    have h3 : √(f (-x) ^ 2) = √(f x ^ 2) := by
      rw [h2]
    exact h3
  
  have h_even : Function.Even (fun x => √(f x ^ 2)) := by
    refine' fun x => _
    -- We need to show that the function is even, i.e., g(-x) = g(x)
    -- By definition, g(-x) = sqrt((f(-x))^2) and g(x) = sqrt((f(x))^2)
    -- From h_main, we have sqrt((f(-x))^2) = sqrt((f(x))^2)
    have h1 : √(f (-x) ^ 2) = √(f x ^ 2) := h_main x
    -- Therefore, g(-x) = g(x)
    simpa [Function.Even] using h1
  
  exact h_even
