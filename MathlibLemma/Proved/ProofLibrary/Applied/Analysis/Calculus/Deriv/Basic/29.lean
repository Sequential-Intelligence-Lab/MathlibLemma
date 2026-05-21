import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma HasDerivAt.div'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x)
    (hx : g x ≠ 0) :
    HasDerivAt (fun y => f y / g y)
      ((f' * g x - f x * g') / (g x)^2) x := by
  have h_inv : HasDerivAt (fun y : 𝕜 => (g y)⁻¹) (-g' * (g x)⁻¹ * (g x)⁻¹) x := by
    have h₁ : HasDerivAt g g' x := hg
    have h₂ : g x ≠ 0 := hx
    convert HasDerivAt.inv h₁ h₂ using 1
    <;> field_simp [h₂, mul_comm]
    <;> ring
    <;> simp_all
    <;> field_simp [h₂]
    <;> ring
  
  have h_mul : HasDerivAt (fun y : 𝕜 => f y * (g y)⁻¹) (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) x := by
    have h₁ : HasDerivAt f f' x := hf
    have h₂ : HasDerivAt (fun y : 𝕜 => (g y)⁻¹) (-g' * (g x)⁻¹ * (g x)⁻¹) x := h_inv
    have h₃ : HasDerivAt (fun y : 𝕜 => f y * (g y)⁻¹) (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) x := by
      convert h₁.mul h₂ using 1
      <;> ring
      <;> simp_all [mul_assoc]
      <;> field_simp [hx]
      <;> ring
    exact h₃
  
  have h_main : (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) = (f' * g x - f x * g') / (g x)^2 := by
    have h₁ : g x ≠ 0 := hx
    have h₂ : (g x : 𝕜) ≠ 0 := by exact_mod_cast h₁
    calc
      (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) =
          (f' * (g x)⁻¹ + f x * (-g' * ((g x)⁻¹ * (g x)⁻¹))) := by ring
      _ = (f' * (g x)⁻¹ + f x * (-g' * ((g x)⁻¹ * (g x)⁻¹))) := rfl
      _ = (f' * (g x)⁻¹ - f x * g' * ((g x)⁻¹ * (g x)⁻¹)) := by ring
      _ = (f' * (g x)⁻¹ - f x * g' * ((g x)⁻¹ * (g x)⁻¹)) := rfl
      _ = (f' * g x / (g x) ^ 2 - f x * g' / (g x) ^ 2) := by
        field_simp [h₁, pow_two]
        <;> ring_nf
        <;> field_simp [h₁]
        <;> ring_nf
        <;> simp_all [mul_assoc]
        <;> ring_nf
        <;> field_simp [h₁]
        <;> ring_nf
      _ = (f' * g x - f x * g') / (g x) ^ 2 := by
        have h₃ : (g x : 𝕜) ≠ 0 := by exact_mod_cast h₁
        field_simp [h₃, pow_two]
        <;> ring_nf
        <;> simp_all [mul_assoc]
        <;> ring_nf
        <;> field_simp [h₃]
        <;> ring_nf
  
  have h_final : HasDerivAt (fun y => f y / g y) ((f' * g x - f x * g') / (g x)^2) x := by
    have h₁ : (fun y : 𝕜 => f y / g y) = (fun y : 𝕜 => f y * (g y)⁻¹) := by
      funext y
      by_cases hy : g y = 0
      · simp_all [hy]
      · field_simp [hy]
        <;> ring
    rw [h₁]
    have h₂ : HasDerivAt (fun y : 𝕜 => f y * (g y)⁻¹) (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) x := h_mul
    have h₃ : (f' * (g x)⁻¹ + f x * (-g' * (g x)⁻¹ * (g x)⁻¹)) = (f' * g x - f x * g') / (g x)^2 := h_main
    convert h₂ using 1
    <;> simp_all
    <;> field_simp [hx]
    <;> ring
  
  exact h_final
