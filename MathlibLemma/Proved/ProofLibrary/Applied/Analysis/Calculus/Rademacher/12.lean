import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma lineDeriv_zero_dir
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    (f : E → F) (x : E) :
    lineDeriv ℝ f x 0 = 0 := by
  have h_main : (fun t : ℝ => f (x + t • (0 : E))) = (fun _ : ℝ => f x) := by
    funext t
    have h₁ : (t : ℝ) • (0 : E) = (0 : E) := by simp [smul_zero]
    have h₂ : x + (t : ℝ) • (0 : E) = x := by
      rw [h₁]
      simp [add_zero]
    rw [h₂]
    <;> simp
  
  have h_deriv : deriv (fun t : ℝ => f (x + t • (0 : E))) 0 = 0 := by
    rw [h_main]
    -- Now we have the constant function (fun _ => f x), whose derivative is 0.
    simp [deriv_const]
    <;>
    (try
      simp_all [Pi.one_apply, add_zero, zero_add, add_assoc, add_left_comm, add_comm])
    <;>
    (try
      norm_num)
    <;>
    (try
      aesop)
  
  have h_final : lineDeriv ℝ f x (0 : E) = 0 := by
    rw [lineDeriv]
    <;> simp_all [h_deriv]
    <;>
    (try
      simp_all [Pi.one_apply, add_zero, zero_add, add_assoc, add_left_comm, add_comm])
    <;>
    (try
      norm_num)
    <;>
    (try
      aesop)
  
  simpa using h_final
